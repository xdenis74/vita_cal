import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/core/utils/proverbs.dart';
import 'package:vita_cal/core/utils/l10n_helpers.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/providers/subscription_provider.dart';
import 'package:vita_cal/screens/paywall/paywall_screen.dart';
import 'package:google_fonts/google_fonts.dart';

enum _AddFoodAction {
  photoFood,
  galleryFood,
  barcode,
  label,
  manual,
  fridge,
  voice,
}

class CameraScreen extends ConsumerStatefulWidget {
  final String? initialMode;

  const CameraScreen({super.key, this.initialMode});

  @override
  ConsumerState<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends ConsumerState<CameraScreen>
    with TickerProviderStateMixin {
  final ImagePicker _picker = ImagePicker();

  bool _isAnalyzing = false;
  File? _pickedFile;
  String? _analyzeMode; // null = food, 'label', 'fridge'

  late AnimationController _scanLineController;
  late Animation<double> _scanLineAnimation;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  int _loadingTextIndex = 0;
  Timer? _textCycleTimer;

  List<String> _loadingTexts(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (_analyzeMode == 'fridge') {
      return [
        l10n.fridgeAnalyzing,
        l10n.fridgeIdentifying,
        l10n.fridgeFindingRecipes,
      ];
    }
    if (_analyzeMode == 'label') {
      return [
        l10n.labelAnalyzing,
        l10n.cameraIdentifying,
        l10n.cameraCalculating,
      ];
    }
    return [
      l10n.cameraAnalyzing,
      l10n.cameraIdentifying,
      l10n.cameraCalculating,
    ];
  }

  late Proverb _randomProverb;

  @override
  void initState() {
    super.initState();
    _randomProverb = Proverbs.random;

    _scanLineController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    _scanLineAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _scanLineController, curve: Curves.easeInOut),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.initialMode == 'label') {
        _pickAndAnalyze(ImageSource.camera, mode: 'label');
      } else if (widget.initialMode == 'fridge') {
        _pickAndAnalyze(ImageSource.camera, mode: 'fridge');
      } else {
        // Default: go directly to camera for food scan
        _pickAndAnalyze(ImageSource.camera);
      }
    });
  }

  @override
  void dispose() {
    _scanLineController.dispose();
    _pulseController.dispose();
    _textCycleTimer?.cancel();
    super.dispose();
  }

  void _startLoadingAnimations() {
    _scanLineController.repeat(reverse: true);
    _pulseController.repeat(reverse: true);

    _textCycleTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      if (mounted) {
        setState(() {
          _loadingTextIndex = (_loadingTextIndex + 1) % 3;
        });
      }
    });
  }

  void _stopLoadingAnimations() {
    _scanLineController.stop();
    _pulseController.stop();
    _textCycleTimer?.cancel();
  }

  void _resetAndShowPicker() {
    setState(() {
      _isAnalyzing = false;
      _pickedFile = null;
      _analyzeMode = null;
      _loadingTextIndex = 0;
    });
    // Go straight back to camera instead of showing the picker sheet
    _pickAndAnalyze(ImageSource.camera);
  }

  Future<void> _showPickerOptions() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);

    final action = await showModalBottomSheet<_AddFoodAction>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Container(
                  width: 36,
                  height: 5,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkDivider
                        : const Color(0xFFD1D1D6),
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.cameraAddFood,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                    color: Theme.of(ctx).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.cameraAddFoodDesc,
                  style: TextStyle(
                    fontSize: 15,
                    color: Theme.of(ctx).textTheme.bodySmall?.color,
                    letterSpacing: -0.2,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // Scan food (camera)
                _PickerOption(
                  icon: CupertinoIcons.camera_fill,
                  label: l10n.cameraScanFood,
                  subtitle: l10n.cameraScanFoodDesc,
                  onTap: () {
                    Haptics.light();
                    Navigator.pop(ctx, _AddFoodAction.photoFood);
                  },
                ),
                const SizedBox(height: 8),

                // Barcode scanner
                _PickerOption(
                  icon: CupertinoIcons.barcode_viewfinder,
                  label: l10n.cameraScanBarcode,
                  subtitle: l10n.cameraScanBarcodeDesc,
                  onTap: () {
                    Haptics.light();
                    Navigator.pop(ctx, _AddFoodAction.barcode);
                  },
                ),
                const SizedBox(height: 8),

                // Food label
                _PickerOption(
                  icon: CupertinoIcons.tag_fill,
                  label: l10n.cameraScanLabel,
                  subtitle: l10n.cameraScanLabelDesc,
                  onTap: () {
                    Haptics.light();
                    Navigator.pop(ctx, _AddFoodAction.label);
                  },
                ),
                const SizedBox(height: 8),

                // Manual entry
                _PickerOption(
                  icon: CupertinoIcons.pencil_outline,
                  label: l10n.cameraManualEntry,
                  subtitle: l10n.cameraManualEntryDesc,
                  onTap: () {
                    Haptics.light();
                    Navigator.pop(ctx, _AddFoodAction.manual);
                  },
                ),
                const SizedBox(height: 8),

                // Voice logging
                _PickerOption(
                  icon: CupertinoIcons.mic_fill,
                  label: 'Voice Logging',
                  subtitle: AppLocalizations.of(ctx).scanFoodVoiceHint,
                  onTap: () {
                    Haptics.light();
                    Navigator.pop(ctx, _AddFoodAction.voice);
                  },
                ),
                const SizedBox(height: 8),

                // Fridge scanner
                _PickerOption(
                  icon: CupertinoIcons.cube_box_fill,
                  label: l10n.cameraScanFridge,
                  subtitle: l10n.cameraScanFridgeDesc,
                  onTap: () {
                    Haptics.light();
                    Navigator.pop(ctx, _AddFoodAction.fridge);
                  },
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );

    if (!mounted) return;

    if (action == null) {
      context.pop();
      return;
    }

    switch (action) {
      case _AddFoodAction.photoFood:
        await _pickAndAnalyze(ImageSource.camera);
        break;
      case _AddFoodAction.galleryFood:
        await _pickAndAnalyze(ImageSource.gallery);
        break;
      case _AddFoodAction.barcode:
        context.pop(); // dismiss camera screen
        context.push('/barcode-scanner');
        break;
      case _AddFoodAction.label:
        await _pickAndAnalyze(ImageSource.camera, mode: 'label');
        break;
      case _AddFoodAction.manual:
        context.pop(); // dismiss camera screen
        context.push('/manual-entry');
        break;
      case _AddFoodAction.fridge:
        await _pickAndAnalyze(ImageSource.camera, mode: 'fridge');
        break;
      case _AddFoodAction.voice:
        context.pop(); // dismiss camera screen
        context.push('/voice-log');
        break;
    }
  }

  Future<void> _pickAndAnalyze(ImageSource source, {String? mode}) async {
    try {
      // Check scan limit before proceeding
      final sub = ref.read(subscriptionProvider).valueOrNull;
      if (sub != null && !sub.canScan) {
        if (!mounted) return;
        // Show paywall
        final result = await Navigator.of(context).push<bool>(
          MaterialPageRoute(
            fullscreenDialog: true,
            builder: (_) => const PaywallScreen(),
          ),
        );
        if (!mounted) return;
        // If user didn't purchase, go back
        if (result != true) {
          context.pop();
          return;
        }
      }

      final XFile? xfile = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );

      if (!mounted) return;

      if (xfile == null) {
        context.pop();
        return;
      }

      final file = File(xfile.path);
      final bytes = await file.readAsBytes();
      final base64String = base64Encode(bytes);

      final extension = xfile.path.split('.').last.toLowerCase();
      String mimeType;
      switch (extension) {
        case 'png':
          mimeType = 'image/png';
          break;
        case 'webp':
          mimeType = 'image/webp';
          break;
        case 'heic':
          mimeType = 'image/heic';
          break;
        case 'jpg':
        case 'jpeg':
        default:
          mimeType = 'image/jpeg';
          break;
      }

      setState(() {
        _pickedFile = file;
        _isAnalyzing = true;
        _analyzeMode = mode;
        _randomProverb = Proverbs.random;
      });

      Haptics.medium();
      _startLoadingAnimations();

      final repo = ref.read(mealRepositoryProvider);

      if (mode == 'fridge') {
        final fridgeAnalysis = await repo.analyzeFridge(base64String, mimeType);

        if (!mounted) return;
        _stopLoadingAnimations();
        Haptics.success();

        // Increment scan count for free users
        ref.read(subscriptionProvider.notifier).incrementScanCount();

        await context.push('/fridge-results', extra: fridgeAnalysis);
        if (!mounted) return;
        _resetAndShowPicker();
      } else if (mode == 'label') {
        final analysis = await repo.analyzeFoodLabel(base64String, mimeType);

        if (!mounted) return;
        _stopLoadingAnimations();
        Haptics.success();

        // Increment scan count for free users
        ref.read(subscriptionProvider.notifier).incrementScanCount();

        await context.push(
          '/analysis-result',
          extra: {
            'analysis': analysis,
            'imageBytes': bytes,
            'mimeType': mimeType,
          },
        );
        if (!mounted) return;
        _resetAndShowPicker();
      } else {
        final analysis = await repo.analyzeFood(base64String, mimeType);

        if (!mounted) return;
        _stopLoadingAnimations();
        Haptics.success();

        // Increment scan count for free users
        ref.read(subscriptionProvider.notifier).incrementScanCount();

        await context.push(
          '/analysis-result',
          extra: {
            'analysis': analysis,
            'imageBytes': bytes,
            'mimeType': mimeType,
          },
        );
        if (!mounted) return;
        _resetAndShowPicker();
      }
    } catch (e) {
      if (!mounted) return;

      _stopLoadingAnimations();
      Haptics.error();
      setState(() => _isAnalyzing = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${AppLocalizations.of(context).cameraAnalysisError} ${e.toString()}',
            style: const TextStyle(fontSize: 14),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.destructive,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );

      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isAnalyzing && _pickedFile != null) {
      return _buildLoadingScreen();
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: const SizedBox.expand(),
    );
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background: picked image, blurred
          Image.file(
            _pickedFile!,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          // Blur + dark overlay
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
            child: Container(color: Colors.black.withValues(alpha: 0.6)),
          ),

          // Scan line animation
          AnimatedBuilder(
            animation: _scanLineAnimation,
            builder: (context, child) {
              return Positioned(
                top:
                    _scanLineAnimation.value *
                    MediaQuery.of(context).size.height,
                left: 0,
                right: 0,
                child: Container(
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        AppColors.accent.withValues(alpha: 0.9),
                        AppColors.accentLight,
                        AppColors.accent.withValues(alpha: 0.9),
                        Colors.transparent,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: 0.6),
                        blurRadius: 24,
                        spreadRadius: 6,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  const Spacer(flex: 3),

                  // Pulsing app logo
                  ScaleTransition(
                    scale: _pulseAnimation,
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        gradient: AppColors.accentGradient,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.accent.withValues(alpha: 0.4),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          'V',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Animated loading text
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: Text(
                      _loadingTexts(context)[_loadingTextIndex],
                      key: ValueKey<int>(_loadingTextIndex),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Progress indicator
                  SizedBox(
                    width: 160,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: const LinearProgressIndicator(
                        backgroundColor: Colors.white24,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.accent,
                        ),
                        minHeight: 3,
                      ),
                    ),
                  ),

                  const Spacer(flex: 2),

                  // Random proverb at bottom
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 18,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _randomProverb.latin,
                          style: GoogleFonts.instrumentSerif(
                            fontSize: 16,
                            fontStyle: FontStyle.italic,
                            color: Colors.white.withValues(alpha: 0.9),
                            letterSpacing: 0.2,
                            height: 1.3,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          AppLocalizations.of(
                            context,
                          ).proverbTranslation(_randomProverb.key),
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white.withValues(alpha: 0.6),
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PickerOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final VoidCallback onTap;

  const _PickerOption({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -0.3,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: theme.textTheme.bodySmall?.color,
                        letterSpacing: -0.1,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                CupertinoIcons.chevron_right,
                size: 16,
                color: theme.textTheme.bodySmall?.color,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
