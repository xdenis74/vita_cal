import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:go_router/go_router.dart';

import 'package:vita_cal/core/constants/app_constants.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/models/food_analysis.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/providers/providers.dart';

enum _VoiceState { idle, listening, processing, results, error }

class VoiceLoggingScreen extends ConsumerStatefulWidget {
  const VoiceLoggingScreen({super.key});

  @override
  ConsumerState<VoiceLoggingScreen> createState() => _VoiceLoggingScreenState();
}

class _VoiceLoggingScreenState extends ConsumerState<VoiceLoggingScreen>
    with TickerProviderStateMixin {
  final SpeechToText _speech = SpeechToText();

  _VoiceState _state = _VoiceState.idle;
  String _recognizedText = '';
  String _errorMessage = '';
  FoodAnalysis? _analysis;
  bool _speechAvailable = false;

  // Audio wave animation
  late AnimationController _waveController;
  late List<Animation<double>> _barAnimations;

  // Listening timer
  Timer? _listenTimer;
  int _listenSecondsLeft = 15;

  // Shimmer animation for processing state
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();

    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    // 5 bars with staggered animations
    _barAnimations = List.generate(5, (i) {
      final begin = i * 0.1;
      final end = begin + 0.6;
      return Tween<double>(begin: 0.3, end: 1.0).animate(
        CurvedAnimation(
          parent: _waveController,
          curve: Interval(
            begin.clamp(0.0, 1.0),
            end.clamp(0.0, 1.0),
            curve: Curves.easeInOut,
          ),
        ),
      );
    });

    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _initSpeech();
  }

  Future<void> _initSpeech() async {
    try {
      _speechAvailable = await _speech.initialize(
        onError: (error) {
          if (!mounted) return;
          if (error.errorMsg == 'error_no_match' ||
              error.errorMsg == 'error_speech_timeout') {
            setState(() {
              _state = _VoiceState.error;
              _errorMessage = AppLocalizations.of(context).voiceNotUnderstood;
            });
          } else if (error.errorMsg == 'error_permission') {
            setState(() {
              _speechAvailable = false;
              _state = _VoiceState.error;
              _errorMessage = AppLocalizations.of(
                context,
              ).voiceSpeechUnavailable;
            });
          }
        },
        onStatus: (status) {
          if (status == 'done' && _state == _VoiceState.listening) {
            _onListeningDone();
          }
        },
      );

      // Don't show error on init — let the user tap the mic first
    } catch (e) {
      _speechAvailable = false;
      // Don't show error on init — will show when user taps mic
    }
  }

  @override
  void dispose() {
    _waveController.dispose();
    _shimmerController.dispose();
    _listenTimer?.cancel();
    try {
      _speech.stop();
    } catch (_) {
      // speech_to_text may throw if never initialized (e.g. simulator)
    }
    super.dispose();
  }

  void _startListening() async {
    if (!_speechAvailable) {
      // Re-try initialization (user may have granted permission since last attempt)
      await _initSpeech();
      if (!_speechAvailable) {
        setState(() {
          _state = _VoiceState.error;
          _errorMessage = AppLocalizations.of(context).voiceSpeechUnavailable;
        });
        return;
      }
    }

    Haptics.light();

    setState(() {
      _state = _VoiceState.listening;
      _recognizedText = '';
      _listenSecondsLeft = 15;
    });

    _waveController.repeat(reverse: true);

    _listenTimer?.cancel();
    _listenTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _listenSecondsLeft--;
      });
      if (_listenSecondsLeft <= 0) {
        timer.cancel();
        try {
          _speech.stop();
        } catch (_) {}
      }
    });

    try {
      await _speech.listen(
        onResult: (result) {
          if (!mounted) return;
          setState(() {
            _recognizedText = result.recognizedWords;
          });
        },
        listenFor: const Duration(seconds: 15),
        pauseFor: const Duration(seconds: 3),
        localeId: 'ro_RO',
      );
    } catch (e) {
      if (!mounted) return;
      _listenTimer?.cancel();
      _waveController.stop();
      _waveController.reset();
      setState(() {
        _state = _VoiceState.error;
        _errorMessage = AppLocalizations.of(context).voiceSpeechUnavailable;
      });
    }
  }

  void _onListeningDone() {
    _listenTimer?.cancel();
    _waveController.stop();
    _waveController.reset();

    if (_recognizedText.trim().isEmpty) {
      setState(() {
        _state = _VoiceState.error;
        _errorMessage = AppLocalizations.of(context).voiceNotUnderstood;
      });
      return;
    }

    _processText();
  }

  Future<void> _processText() async {
    setState(() {
      _state = _VoiceState.processing;
    });
    _shimmerController.repeat();

    try {
      final repo = ref.read(mealRepositoryProvider);
      final analysis = await repo.estimateFromText(_recognizedText);

      if (!mounted) return;
      _shimmerController.stop();

      setState(() {
        _analysis = analysis;
        _state = _VoiceState.results;
      });

      Haptics.success();
    } catch (e) {
      if (!mounted) return;
      _shimmerController.stop();

      setState(() {
        _state = _VoiceState.error;
        _errorMessage = AppLocalizations.of(context).voiceAnalysisError;
      });

      Haptics.error();
    }
  }

  Future<void> _confirmMeal() async {
    final analysis = _analysis;
    if (analysis == null) return;

    Haptics.medium();

    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;

    try {
      final mealType = AppConstants.mealTypeFromHour(DateTime.now().hour);
      final repo = ref.read(mealRepositoryProvider);
      final meal = await repo.addMeal(
        userId: userId,
        photoUrl: null,
        mealType: mealType,
        analysis: analysis,
      );

      if (!mounted) return;

      ref.read(todayMealsProvider.notifier).addMeal(meal);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(
                context,
              ).voiceMealAdded(analysis.mealName, analysis.totalCalories),
              style: const TextStyle(fontSize: 14),
            ),
            behavior: SnackBarBehavior.floating,
            backgroundColor: AppColors.accent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            duration: const Duration(seconds: 2),
          ),
        );
        context.pop(true);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).voiceSaveError(e.toString()),
            style: const TextStyle(fontSize: 14),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.destructive,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            // Handle bar + close button row
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 36,
                  height: 5,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkDivider : const Color(0xFFD1D1D6),
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
                Positioned(
                  right: 12,
                  child: CupertinoButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => context.pop(),
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.1)
                            : Colors.black.withValues(alpha: 0.06),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        CupertinoIcons.xmark,
                        size: 14,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Title
            Text(
              AppLocalizations.of(context).voiceLoggingTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.5,
                color: isDark ? AppColors.darkText : AppColors.lightText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              AppLocalizations.of(context).voiceDescribeFood,
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Main content based on state
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _buildStateContent(isDark),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildStateContent(bool isDark) {
    switch (_state) {
      case _VoiceState.idle:
        return _buildIdleState(isDark);
      case _VoiceState.listening:
        return _buildListeningState(isDark);
      case _VoiceState.processing:
        return _buildProcessingState(isDark);
      case _VoiceState.results:
        return _buildResultsState(isDark);
      case _VoiceState.error:
        return _buildErrorState(isDark);
    }
  }

  Widget _buildIdleState(bool isDark) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 32),
        GestureDetector(
          onTap: _startListening,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: AppColors.accentGradient,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.3),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: const Icon(
              CupertinoIcons.mic_fill,
              color: Colors.white,
              size: 40,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          AppLocalizations.of(context).voicePressAndSpeak,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: isDark ? AppColors.darkText : AppColors.lightText,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          AppLocalizations.of(context).voiceExample,
          style: TextStyle(
            fontSize: 13,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
            fontStyle: FontStyle.italic,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildListeningState(bool isDark) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 24),
        // Audio wave visualization
        SizedBox(
          height: 60,
          child: AnimatedBuilder(
            animation: _waveController,
            builder: (context, _) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: List.generate(5, (i) {
                  final height = _barAnimations[i].value * 50;
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: 8,
                    height: max(10, height),
                    decoration: BoxDecoration(
                      gradient: AppColors.accentGradient,
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accent.withValues(alpha: 0.3),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                  );
                }),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Text(
          AppLocalizations.of(context).voiceListening,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.accent,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '$_listenSecondsLeft s',
          style: TextStyle(
            fontSize: 14,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 16),
        if (_recognizedText.isNotEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              _recognizedText,
              style: TextStyle(
                fontSize: 16,
                color: isDark ? AppColors.darkText : AppColors.lightText,
              ),
            ),
          ),
        const SizedBox(height: 16),
        // Stop button
        TextButton.icon(
          onPressed: () {
            try {
              _speech.stop();
            } catch (_) {}
          },
          icon: const Icon(CupertinoIcons.stop_fill, size: 16),
          label: Text(AppLocalizations.of(context).voiceStop),
          style: TextButton.styleFrom(foregroundColor: AppColors.destructive),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildProcessingState(bool isDark) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 40),
        SizedBox(
          width: 48,
          height: 48,
          child: CircularProgressIndicator(
            strokeWidth: 3,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
          ),
        ),
        const SizedBox(height: 20),
        AnimatedBuilder(
          animation: _shimmerController,
          builder: (context, child) {
            return ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.accent,
                    AppColors.accentLight,
                    AppColors.accent,
                  ],
                  stops: [
                    (_shimmerController.value - 0.3).clamp(0.0, 1.0),
                    _shimmerController.value,
                    (_shimmerController.value + 0.3).clamp(0.0, 1.0),
                  ],
                ).createShader(bounds);
              },
              child: Text(
                AppLocalizations.of(context).voiceAnalyzing,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  letterSpacing: -0.3,
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        if (_recognizedText.isNotEmpty)
          Text(
            '"$_recognizedText"',
            style: TextStyle(
              fontSize: 14,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ),
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildResultsState(bool isDark) {
    final analysis = _analysis;
    if (analysis == null) return const SizedBox.shrink();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 8),

        // Food items list
        ...analysis.items.map((item) => _buildFoodItemCard(item, isDark)),

        const SizedBox(height: 12),

        // Total row
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            gradient: AppColors.accentGradient,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.3,
                ),
              ),
              Text(
                '${analysis.totalCalories} kcal',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // Macros summary row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildMacroChip(
              'P',
              '${analysis.totalProtein.toStringAsFixed(0)}g',
              AppColors.protein,
              isDark,
            ),
            _buildMacroChip(
              'C',
              '${analysis.totalCarbs.toStringAsFixed(0)}g',
              AppColors.carbs,
              isDark,
            ),
            _buildMacroChip(
              'G',
              '${analysis.totalFat.toStringAsFixed(0)}g',
              AppColors.fat,
              isDark,
            ),
          ],
        ),

        const SizedBox(height: 8),

        // Health score / confidence
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              CupertinoIcons.heart_fill,
              size: 14,
              color: _healthColor(analysis.healthScore),
            ),
            const SizedBox(width: 4),
            Text(
              AppLocalizations.of(
                context,
              ).voiceHealthScore(analysis.healthScore),
              style: TextStyle(
                fontSize: 13,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // Confirm button
        SizedBox(
          width: double.infinity,
          height: 52,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: AppColors.accentGradient,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withValues(alpha: 0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: _confirmMeal,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                AppLocalizations.of(
                  context,
                ).voiceAddCalories(analysis.totalCalories),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        // Retry button
        TextButton(
          onPressed: () {
            setState(() {
              _state = _VoiceState.idle;
              _analysis = null;
              _recognizedText = '';
            });
          },
          child: Text(
            AppLocalizations.of(context).voiceRetry,
            style: TextStyle(fontSize: 14, color: AppColors.accent),
          ),
        ),

        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildFoodItemCard(AnalyzedItem item, bool isDark) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                    letterSpacing: -0.2,
                  ),
                ),
                if (item.quantity.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    item.quantity,
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${item.calories} kcal',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.darkText : AppColors.lightText,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'P${item.protein.toStringAsFixed(0)} C${item.carbs.toStringAsFixed(0)} G${item.fat.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 11,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMacroChip(String label, String value, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(bool isDark) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 32),
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: AppColors.destructive.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            CupertinoIcons.exclamationmark_triangle_fill,
            color: AppColors.destructive,
            size: 32,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _errorMessage,
          style: TextStyle(
            fontSize: 15,
            color: isDark ? AppColors.darkText : AppColors.lightText,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            onPressed: () async {
              if (!_speechAvailable) {
                await _initSpeech();
              }
              if (!mounted) return;
              setState(() {
                _state = _VoiceState.idle;
                _errorMessage = '';
              });
            },
            icon: const Icon(CupertinoIcons.mic_fill, size: 18),
            label: Text(
              AppLocalizations.of(context).voiceRetry,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
      ],
    );
  }

  Color _healthColor(int score) {
    if (score >= 7) return AppColors.healthGreen;
    if (score >= 4) return AppColors.healthYellow;
    return AppColors.healthOrange;
  }
}
