import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

import '../models/exercise_template.dart';
import '../data/exercise_database.dart';
import '../providers/workout_provider.dart';
import '../widgets/exercise_preview_tile.dart';
import 'active_workout_screen.dart';

class WorkoutPreviewScreen extends ConsumerStatefulWidget {
  final WorkoutCategory category;

  const WorkoutPreviewScreen({super.key, required this.category});

  @override
  ConsumerState<WorkoutPreviewScreen> createState() =>
      _WorkoutPreviewScreenState();
}

class _WorkoutPreviewScreenState extends ConsumerState<WorkoutPreviewScreen>
    with TickerProviderStateMixin {
  late AnimationController _heroController;
  late AnimationController _buttonController;
  late Animation<double> _heroFade;
  late Animation<Offset> _heroSlide;
  late Animation<double> _buttonScale;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _heroController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _heroFade = CurvedAnimation(
      parent: _heroController,
      curve: Curves.easeOut,
    );
    _heroSlide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _heroController,
      curve: Curves.easeOutCubic,
    ));

    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
      lowerBound: 0.0,
      upperBound: 1.0,
    );
    _buttonScale = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.easeInOut),
    );

    _heroController.forward();
  }

  @override
  void dispose() {
    _heroController.dispose();
    _buttonController.dispose();
    super.dispose();
  }

  String _getLocalizedName(AppLocalizations l10n) {
    return switch (widget.category.id) {
      'chest' => l10n.workoutChest,
      'back' => l10n.workoutBack,
      'legs' => l10n.workoutLegs,
      'shoulders' => l10n.workoutShoulders,
      'arms' => l10n.workoutArms,
      'fullBody' => l10n.workoutFullBody,
      'cardio' => l10n.workoutCardio,
      'custom' => l10n.workoutCustom,
      _ => widget.category.name,
    };
  }

  Future<void> _startWorkout() async {
    if (_isLoading) return;
    setState(() => _isLoading = true);
    HapticFeedback.mediumImpact();

    try {
      await ref
          .read(workoutProvider.notifier)
          .startWorkout(widget.category);

      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, _, _) => const ActiveWorkoutScreen(),
            transitionsBuilder: (_, animation, _, child) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.05),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  )),
                  child: child,
                ),
              );
            },
            transitionDuration: const Duration(milliseconds: 400),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(Localizations.localeOf(context).languageCode == 'ro'
                ? 'Eroare la pornire. Încearcă din nou.'
                : 'Error starting workout. Try again.'),
            backgroundColor: const Color(0xFF1E2128),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final estimatedMin = getEstimatedDuration(widget.category.exercises);
    final l10n = AppLocalizations.of(context);
    final accentColor = Color(widget.category.accentColor);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0F13),
      body: Column(
        children: [
          // Header
          SafeArea(
            bottom: false,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF1E2128),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.chevron_left,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _getLocalizedName(l10n),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero card with animation
                  SlideTransition(
                    position: _heroSlide,
                    child: FadeTransition(
                      opacity: _heroFade,
                      child: Container(
                        width: double.infinity,
                        margin: const EdgeInsets.all(16),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: const Color(0xFF111318),
                          borderRadius: BorderRadius.circular(24),
                          border: Border(
                            top: BorderSide(
                              color: accentColor.withValues(alpha: 0.4),
                              width: 2,
                            ),
                          ),
                        ),
                        child: Column(
                          children: [
                            // Animated icon with glow
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: accentColor.withValues(alpha: 0.12),
                              ),
                              alignment: Alignment.center,
                              child: Icon(
                                widget.category.icon,
                                size: 36,
                                color: accentColor,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              l10n.workoutWorkoutName(
                                  _getLocalizedName(l10n)),
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${l10n.workoutExerciseCount(widget.category.exerciseCount)} · ${l10n.workoutEstimatedMin(estimatedMin)}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF888888),
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),

                            // Animated start button
                            GestureDetector(
                              onTapDown: (_) => _buttonController.forward(),
                              onTapUp: (_) {
                                _buttonController.reverse();
                                _startWorkout();
                              },
                              onTapCancel: () =>
                                  _buttonController.reverse(),
                              child: AnimatedBuilder(
                                animation: _buttonScale,
                                builder: (context, child) {
                                  return Transform.scale(
                                    scale: _buttonScale.value,
                                    child: child,
                                  );
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  width: double.infinity,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        accentColor,
                                        accentColor.withValues(alpha: 0.8),
                                      ],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [
                                      BoxShadow(
                                        color:
                                            accentColor.withValues(alpha: 0.3),
                                        blurRadius: 12,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  alignment: Alignment.center,
                                  child: _isLoading
                                      ? const SizedBox(
                                          width: 22,
                                          height: 22,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.5,
                                            color: Colors.white,
                                          ),
                                        )
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              Icons.play_arrow_rounded,
                                              color: Colors.white,
                                              size: 24,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              l10n.workoutStartWorkout,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Section title
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    child: Text(
                      l10n.workoutExercisesIncluded,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF888888),
                      ),
                    ),
                  ),

                  // Staggered exercise list
                  ...List.generate(widget.category.exercises.length, (i) {
                    return TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: Duration(milliseconds: 400 + i * 80),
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
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: ExercisePreviewTile(
                          exercise: widget.category.exercises[i],
                          index: i,
                          accentColor: accentColor,
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
