import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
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

class _ActiveWorkoutScreenState extends ConsumerState<ActiveWorkoutScreen>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  late final DateTime _startTime;
  late final Stream<int> _timerStream;
  late final StreamSubscription<int> _timerSub;
  int _elapsedSeconds = 0;

  late AnimationController _entryController;

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
    _timerStream = Stream.periodic(const Duration(seconds: 1), (_) => 0);
    _timerSub = _timerStream.listen((_) {
      if (mounted) {
        setState(() => _elapsedSeconds = DateTime.now().difference(_startTime).inSeconds);
      }
    });

    _entryController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _entryController.forward();
  }

  @override
  void dispose() {
    _timerSub.cancel();
    _scrollController.dispose();
    _entryController.dispose();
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
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          l10n.workoutDiscardTitle,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.onSurface,
          ),
        ),
        content: Text(
          l10n.workoutDiscardMessage,
          style: TextStyle(
            fontSize: 14,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              l10n.workoutContinue,
              style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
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
    final l10n = AppLocalizations.of(context);

    if (workout.remainingSets > 0) {
      final theme = Theme.of(context);
      final confirm = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            l10n.workoutUnfinishedTitle,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          content: Text(
            l10n.workoutUnfinishedMessage(workout.remainingSets),
            style: TextStyle(
              fontSize: 14,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(
                l10n.workoutCancel,
                style: TextStyle(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(
                l10n.workoutFinishBtn,
                style: const TextStyle(color: AppColors.accent),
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
        PageRouteBuilder(
          pageBuilder: (_, _, _) => WorkoutCompleteScreen(
            workoutName: workout.workoutName,
            duration: _elapsedSeconds,
            exerciseCount: workout.totalExercises,
            totalSets: workout.completedSets,
            totalVolume: workout.totalVolume,
            estimatedCalories: workout.estimatedCalories,
          ),
          transitionsBuilder: (_, animation, _, child) {
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
              ),
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.95, end: 1.0).animate(
                  CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  ),
                ),
                child: child,
              ),
            );
          },
          transitionDuration: const Duration(milliseconds: 500),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final workout = ref.watch(workoutProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0D0F13) : AppColors.lightBackground;
    final surfaceColor = isDark ? const Color(0xFF1E2128) : AppColors.lightSurface;
    final primaryText = isDark ? Colors.white : AppColors.lightText;
    final secondaryText = isDark ? const Color(0xFF666666) : AppColors.lightTextTertiary;

    if (!workout.isActive) {
      return Scaffold(
        backgroundColor: bgColor,
        body: const Center(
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
        if (!didPop) _showDiscardDialog();
      },
      child: Scaffold(
        backgroundColor: bgColor,
        body: Stack(
          children: [
            Column(
              children: [
                // Fixed header
                SafeArea(
                  bottom: false,
                  child: FadeTransition(
                    opacity: CurvedAnimation(
                      parent: _entryController,
                      curve: Curves.easeOut,
                    ),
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
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: surfaceColor,
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                Icons.close,
                                color: primaryText,
                                size: 18,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Workout name
                          Expanded(
                            child: Text(
                              workout.workoutName,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: primaryText,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),

                          // Timer with pulse effect
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: surfaceColor,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.timer_outlined,
                                  size: 14,
                                  color: Color(0xFF464B65),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  _formatTime(_elapsedSeconds),
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: primaryText,
                                    fontFeatures: const [FontFeature.tabularFigures()],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),

                          // Finish button
                          GestureDetector(
                            onTap: _handleFinish,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF464B65),
                                    Color(0xFF3A3F55),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                AppLocalizations.of(context).workoutFinishBtn,
                                style: const TextStyle(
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
                ),

                // Animated progress bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: progressValue),
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) {
                      return SizedBox(
                        height: 4,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(2),
                          child: LinearProgressIndicator(
                            value: value,
                            backgroundColor: surfaceColor,
                            valueColor:
                                const AlwaysStoppedAnimation<Color>(
                              Color(0xFF464B65),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Progress text
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Text(
                        '${workout.completedExercises}/${workout.totalExercises} ${AppLocalizations.of(context).workoutExercises.toLowerCase()}',
                        style: TextStyle(
                          fontSize: 12,
                          color: secondaryText,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${workout.completedSets}/${workout.totalSets} sets',
                        style: TextStyle(
                          fontSize: 12,
                          color: secondaryText,
                        ),
                      ),
                    ],
                  ),
                ),

                // Exercise list with staggered animation
                Expanded(
                  child: AnimatedBuilder(
                    animation: _entryController,
                    builder: (context, child) => child!,
                    child: ListView.builder(
                      controller: _scrollController,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.only(bottom: 100),
                      itemCount: workout.exercises.length,
                      itemBuilder: (_, i) {
                        return TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: 1.0),
                          duration: Duration(milliseconds: 400 + i * 100),
                          curve: Curves.easeOutCubic,
                          builder: (context, value, child) {
                            return Opacity(
                              opacity: value,
                              child: Transform.translate(
                                offset: Offset(0, 20 * (1 - value)),
                                child: child,
                              ),
                            );
                          },
                          child: ExerciseCard(
                            exerciseData: workout.exercises[i],
                            exerciseIndex: i,
                            scrollController: _scrollController,
                          ),
                        );
                      },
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
