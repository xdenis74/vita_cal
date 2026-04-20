import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/providers/streak_freeze_provider.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/providers/gamification_provider.dart';

class StreakLostOverlay extends ConsumerStatefulWidget {
  final int lostStreakLength;
  final int longestStreak;
  final VoidCallback? onDismiss;

  const StreakLostOverlay({
    super.key,
    required this.lostStreakLength,
    required this.longestStreak,
    this.onDismiss,
  });

  @override
  ConsumerState<StreakLostOverlay> createState() => _StreakLostOverlayState();
}

class _StreakLostOverlayState extends ConsumerState<StreakLostOverlay>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _bounceController;
  late AnimationController _progressController;
  late Animation<double> _fadeIn;
  late Animation<double> _bounce;
  late Animation<double> _contentSlide;
  late Animation<double> _progressAnim;

  @override
  void initState() {
    super.initState();

    // Fade in background
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeIn = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);

    // Bounce for emoji
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _bounce = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 1.15,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.15,
          end: 0.9,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 20,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.9,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
      ),
    ]).animate(_bounceController);

    // Content slide up
    _contentSlide = Tween<double>(begin: 40.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    // Progress bar animation
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    final progressValue = widget.longestStreak > 0
        ? (widget.lostStreakLength / widget.longestStreak).clamp(0.0, 1.0)
        : 0.0;
    _progressAnim = Tween<double>(begin: 0.0, end: progressValue).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeOutCubic),
    );

    // Start animations in sequence
    _fadeController.forward().then((_) {
      _bounceController.forward();
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) _progressController.forward();
      });
    });

    Haptics.heavy();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _bounceController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  void _dismiss() {
    ref.read(streakFreezeProvider.notifier).dismissStreakLost();
    _fadeController.reverse().then((_) {
      if (mounted) widget.onDismiss?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gamification = ref.watch(gamificationProvider).valueOrNull;
    final currentXP = gamification?.totalXP ?? 0;
    final hasEnoughXP = currentXP >= 200;

    return AnimatedBuilder(
      animation: Listenable.merge([
        _fadeController,
        _bounceController,
        _progressController,
      ]),
      builder: (context, _) {
        return Material(
          type: MaterialType.transparency,
          child: Stack(
            children: [
              // Dark overlay background
              Positioned.fill(
                child: GestureDetector(
                  onTap: () {}, // Block taps on background
                  child: ColoredBox(
                    color: Colors.black.withValues(alpha: 0.85 * _fadeIn.value),
                  ),
                ),
              ),

              // Content
              Center(
                child: Opacity(
                  opacity: _fadeIn.value,
                  child: Transform.translate(
                    offset: Offset(0, _contentSlide.value),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Sad icon with bounce
                          Transform.scale(
                            scale: _bounce.value,
                            child: Icon(
                              Icons.heart_broken,
                              size: 80,
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                          ),

                          const SizedBox(height: 28),

                          // Title
                          Text(
                            AppLocalizations.of(context).streakLostTitle,
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: isDark
                                  ? AppColors.darkText
                                  : AppColors.lightText,
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Subtitle - days held
                          Text(
                            AppLocalizations.of(
                              context,
                            ).streakLostSubtitle(widget.lostStreakLength),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w400,
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                              height: 1.4,
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Record text
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Flexible(
                                child: Text(
                                  AppLocalizations.of(
                                    context,
                                  ).streakLostRecord(widget.longestStreak),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: isDark
                                        ? AppColors.darkText.withValues(
                                            alpha: 0.7,
                                          )
                                        : AppColors.lightText.withValues(
                                            alpha: 0.7,
                                          ),
                                    height: 1.4,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.emoji_events,
                                size: 18,
                                color: AppColors.goldenYellow,
                              ),
                            ],
                          ),

                          const SizedBox(height: 28),

                          // Animated progress bar
                          _buildProgressBar(isDark),

                          const SizedBox(height: 36),

                          // Primary button - Restart
                          SizedBox(
                            width: double.infinity,
                            height: 56,
                            child: ElevatedButton(
                              onPressed: () {
                                Haptics.medium();
                                _dismiss();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.accent,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    AppLocalizations.of(
                                      context,
                                    ).streakLostRestart,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(
                                    Icons.fitness_center,
                                    size: 20,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Secondary button - Buy freeze (only if enough XP)
                          if (hasEnoughXP) ...[
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: TextButton(
                                onPressed: () async {
                                  Haptics.light();
                                  final notifier = ref.read(
                                    streakFreezeProvider.notifier,
                                  );
                                  final gamNotifier = ref.read(
                                    gamificationProvider.notifier,
                                  );
                                  final success = await notifier
                                      .buyFreezeWithXP(currentXP, (
                                        amount,
                                      ) async {
                                        await gamNotifier.addXP(-amount);
                                      });
                                  if (success && mounted) {
                                    Haptics.success();
                                    _dismiss();
                                  }
                                },
                                style: TextButton.styleFrom(
                                  foregroundColor: AppColors.accent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  AppLocalizations.of(
                                    context,
                                  ).streakLostBuyFreeze(200),
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.accent.withValues(
                                      alpha: 0.9,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],

                          const SizedBox(height: 24),

                          // Bottom motivational text
                          Text(
                            AppLocalizations.of(context).streakLostMotivation,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.italic,
                              color: isDark
                                  ? AppColors.darkTextSecondary.withValues(
                                      alpha: 0.7,
                                    )
                                  : AppColors.lightTextSecondary.withValues(
                                      alpha: 0.7,
                                    ),
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProgressBar(bool isDark) {
    final l10n = AppLocalizations.of(context);
    final label = l10n.streakDaysLabel(
      widget.lostStreakLength,
      widget.longestStreak,
    );

    return Column(
      children: [
        // Label row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.streakProgress,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isDark ? AppColors.darkText : AppColors.lightText,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Bar
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            height: 12,
            width: double.infinity,
            child: Stack(
              children: [
                // Background track
                Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.1)
                        : Colors.black.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                // Filled portion
                FractionallySizedBox(
                  widthFactor: _progressAnim.value,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: AppColors.accentGradient,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
