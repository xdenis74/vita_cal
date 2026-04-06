import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

import '../providers/workout_provider.dart';
import '../widgets/exercise_card.dart';
import '../widgets/rest_timer_overlay.dart';
import 'workout_complete_screen.dart';

class ActiveWorkoutScreen extends ConsumerStatefulWidget {
  const ActiveWorkoutScreen({super.key});

  @override
  ConsumerState<ActiveWorkoutScreen> createState() =>
      _ActiveWorkoutScreenState();
}

class _ActiveWorkoutScreenState extends ConsumerState<ActiveWorkoutScreen> {
  final ScrollController _scrollController = ScrollController();
  late final Stream<int> _timerStream;
  late final StreamSubscription<int> _timerSub;
  int _elapsedSeconds = 0;

  @override
  void initState() {
    super.initState();
    _timerStream = Stream.periodic(const Duration(seconds: 1), (i) => i + 1);
    _timerSub = _timerStream.listen((s) {
      if (mounted) setState(() => _elapsedSeconds = s);
    });
  }

  @override
  void dispose() {
    _timerSub.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  String _formatTime(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  Future<void> _showDiscardDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E2128),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          l10n.workoutDiscardTitle,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          l10n.workoutDiscardMessage,
          style: const TextStyle(
            color: Color(0xFF888888),
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              l10n.workoutContinue,
              style: const TextStyle(color: Color(0xFF888888)),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              l10n.workoutDiscard,
              style: const TextStyle(color: Color(0xFFE53935)),
            ),
          ),
        ],
      ),
    );

    if (result == true && mounted) {
      await ref.read(workoutProvider.notifier).cancelWorkout();
      if (mounted) {
        context.go('/gym');
      }
    }
  }

  Future<void> _handleFinish() async {
    final workout = ref.read(workoutProvider);

    final l10n = AppLocalizations.of(context)!;
    if (workout.remainingSets > 0) {
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF1E2128),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            l10n.workoutUnfinishedTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Text(
            l10n.workoutUnfinishedMessage(workout.remainingSets),
            style: const TextStyle(
              color: Color(0xFF888888),
              fontSize: 14,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(
                l10n.workoutCancel,
                style: const TextStyle(color: Color(0xFF888888)),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(
                l10n.workoutFinishBtn,
                style: const TextStyle(color: Color(0xFF464B65)),
              ),
            ),
          ],
        ),
      );

      if (confirm != true) return;
    }

    await _finishWorkout();
  }

  Future<void> _finishWorkout() async {
    final workout = ref.read(workoutProvider);
    await ref.read(workoutProvider.notifier).finishWorkout();
    HapticFeedback.heavyImpact();

    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => WorkoutCompleteScreen(
            workoutName: workout.workoutName,
            duration: _elapsedSeconds,
            exerciseCount: workout.totalExercises,
            totalSets: workout.completedSets,
            totalVolume: workout.totalVolume,
            estimatedCalories: workout.estimatedCalories,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final workout = ref.watch(workoutProvider);

    if (!workout.isActive) {
      return const Scaffold(
        backgroundColor: Color(0xFF0D0F13),
        body: Center(
          child: CircularProgressIndicator(
            color: Color(0xFF464B65),
          ),
        ),
      );
    }

    final progressValue = workout.totalSets > 0
        ? workout.completedSets / workout.totalSets
        : 0.0;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _showDiscardDialog();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFF0D0F13),
        body: Stack(
          children: [
            Column(
              children: [
                // Fixed header
                SafeArea(
                  bottom: false,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        // Close button
                        GestureDetector(
                          onTap: _showDiscardDialog,
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF1E2128),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),

                        // Workout name
                        Expanded(
                          child: Text(
                            workout.workoutName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),

                        // Timer
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.timer_outlined,
                              size: 16,
                              color: Color(0xFF888888),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _formatTime(_elapsedSeconds),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Color(0xFF888888),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 12),

                        // Finish button
                        GestureDetector(
                          onTap: _handleFinish,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF464B65),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              AppLocalizations.of(context)!.workoutFinishBtn,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Progress bar
                Container(
                  height: 3,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: progressValue,
                      backgroundColor: const Color(0xFF1E2128),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFF464B65),
                      ),
                    ),
                  ),
                ),

                // Progress text
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '${workout.completedExercises}/${workout.totalExercises} ${AppLocalizations.of(context)!.workoutExercises.toLowerCase()}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF666666),
                      ),
                    ),
                  ),
                ),

                // Scroll area with exercises
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.only(bottom: 100),
                    itemCount: workout.exercises.length,
                    itemBuilder: (_, i) => ExerciseCard(
                      exerciseData: workout.exercises[i],
                      exerciseIndex: i,
                      scrollController: _scrollController,
                    ),
                  ),
                ),
              ],
            ),

            // Rest timer overlay
            if (workout.restTimerSeconds != null) const RestTimerOverlay(),
          ],
        ),
      ),
    );
  }
}
