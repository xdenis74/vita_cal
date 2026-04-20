import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import '../providers/workout_provider.dart';
import '../workout_colors.dart';

class RestTimerOverlay extends ConsumerStatefulWidget {
  const RestTimerOverlay({super.key});

  @override
  ConsumerState<RestTimerOverlay> createState() => _RestTimerOverlayState();
}

class _RestTimerOverlayState extends ConsumerState<RestTimerOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _entryController;
  late Animation<double> _bgFade;
  late Animation<double> _dialogScale;
  bool _didVibrateLow = false;
  bool _didVibrateEnd = false;

  @override
  void initState() {
    super.initState();
    _entryController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _bgFade = CurvedAnimation(
      parent: _entryController,
      curve: Curves.easeOut,
    );
    _dialogScale = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _entryController, curve: Curves.easeOutCubic),
    );
    _entryController.forward();
  }

  @override
  void dispose() {
    _entryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final workoutState = ref.watch(workoutProvider);
    final remaining = workoutState.restTimerSeconds;
    final total = workoutState.restTimerTotal;

    if (remaining == null || remaining <= 0) {
      return const SizedBox.shrink();
    }

    // Vibrate at countdown thresholds
    if (remaining <= 3 && !_didVibrateLow) {
      _didVibrateLow = true;
      HapticFeedback.lightImpact();
    }
    if (remaining <= 1 && !_didVibrateEnd) {
      _didVibrateEnd = true;
      HapticFeedback.heavyImpact();
    }

    final progress = (total > 0 ? remaining / total : 0.0).clamp(0.0, 1.0);
    final minutes = remaining ~/ 60;
    final seconds = remaining % 60;
    final timeString =
        '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    final isLow = remaining <= 5;
    final c = WorkoutColors.of(context);

    return Stack(
      children: [
        // Background overlay
        Positioned.fill(
          child: FadeTransition(
            opacity: _bgFade,
            child: GestureDetector(
              onTap: () {
                ref.read(workoutProvider.notifier).skipRest();
              },
              child: Container(
                color: Colors.black.withValues(alpha: 0.7),
              ),
            ),
          ),
        ),
        // Timer dialog
        Center(
          child: FadeTransition(
            opacity: _bgFade,
            child: ScaleTransition(
              scale: _dialogScale,
              child: Container(
                width: 280,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 28,
                ),
                decoration: BoxDecoration(
                  color: c.card,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: c.border,
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppLocalizations.of(context).workoutPause,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: c.tertiaryText,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Circular progress with countdown
                    SizedBox(
                      width: 160,
                      height: 160,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 160,
                            height: 160,
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(
                                begin: (remaining + 1) / total,
                                end: progress,
                              ),
                              duration: const Duration(milliseconds: 900),
                              curve: Curves.linear,
                              builder: (_, value, _) {
                                return CircularProgressIndicator(
                                  value: value,
                                  strokeWidth: 4,
                                  backgroundColor: c.surface,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    isLow
                                        ? const Color(0xFF8E7A2E)
                                        : const Color(0xFF464B65),
                                  ),
                                  strokeCap: StrokeCap.round,
                                );
                              },
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AnimatedDefaultTextStyle(
                                duration: const Duration(milliseconds: 200),
                                style: TextStyle(
                                  fontSize: isLow ? 52 : 48,
                                  fontWeight: FontWeight.w300,
                                  color: isLow
                                      ? const Color(0xFF8E7A2E)
                                      : c.primaryText,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures()
                                  ],
                                  letterSpacing: 2,
                                ),
                                child: Text(timeString),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Skip button
                    GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        ref.read(workoutProvider.notifier).skipRest();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${AppLocalizations.of(context).workoutSkipRest} →',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF464B65),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
