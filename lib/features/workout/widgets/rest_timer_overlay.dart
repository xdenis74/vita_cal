import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import '../providers/workout_provider.dart';

class RestTimerOverlay extends ConsumerWidget {
  const RestTimerOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workoutState = ref.watch(workoutProvider);
    final remaining = workoutState.restTimerSeconds;
    final total = workoutState.restTimerTotal;

    // Don't show if no timer is active
    if (remaining == null || remaining <= 0) {
      return const SizedBox.shrink();
    }

    // Trigger vibration when timer reaches 0 on next frame
    if (remaining == 1) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Check again in case state changed
        final currentRemaining =
            ref.read(workoutProvider).restTimerSeconds;
        if (currentRemaining == null || currentRemaining <= 0) {
          HapticFeedback.vibrate();
          Future.delayed(const Duration(milliseconds: 200), () {
            HapticFeedback.vibrate();
          });
          Future.delayed(const Duration(milliseconds: 400), () {
            HapticFeedback.vibrate();
          });
        }
      });
    }

    final progress = total > 0 ? remaining / total : 0.0;
    final minutes = remaining ~/ 60;
    final seconds = remaining % 60;
    final timeString =
        '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';

    return Stack(
      children: [
        // Background overlay
        Positioned.fill(
          child: GestureDetector(
            onTap: () {
              // Allow dismissing by tapping background
              ref.read(workoutProvider.notifier).skipRest();
            },
            child: Container(
              color: Colors.black.withValues(alpha: 0.7),
            ),
          ),
        ),
        // Timer dialog
        Center(
          child: Container(
            width: 280,
            padding: const EdgeInsets.symmetric(
              horizontal: 32,
              vertical: 24,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF111318),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppLocalizations.of(context)!.workoutPause,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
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
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 4,
                          backgroundColor: const Color(0xFF1E2128),
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFF464B65),
                          ),
                          strokeCap: StrokeCap.round,
                        ),
                      ),
                      Text(
                        timeString,
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                          fontFamily: '.SF Pro Rounded',
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Skip button
                TextButton(
                  onPressed: () {
                    ref.read(workoutProvider.notifier).skipRest();
                  },
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                  ),
                  child: Text(
                    '${AppLocalizations.of(context)!.workoutSkipRest} \u2192',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF464B65),
                      fontWeight: FontWeight.w600,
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
