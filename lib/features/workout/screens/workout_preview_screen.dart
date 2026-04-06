import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

import '../models/exercise_template.dart';
import '../data/exercise_database.dart';
import '../providers/workout_provider.dart';
import '../widgets/exercise_preview_tile.dart';
import 'active_workout_screen.dart';

class WorkoutPreviewScreen extends ConsumerWidget {
  final WorkoutCategory category;

  const WorkoutPreviewScreen({super.key, required this.category});

  String _getLocalizedName(AppLocalizations l10n) {
    return switch (category.id) {
      'chest' => l10n.workoutChest,
      'back' => l10n.workoutBack,
      'legs' => l10n.workoutLegs,
      'shoulders' => l10n.workoutShoulders,
      'arms' => l10n.workoutArms,
      'fullBody' => l10n.workoutFullBody,
      'cardio' => l10n.workoutCardio,
      'custom' => l10n.workoutCustom,
      _ => category.name,
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estimatedMin = getEstimatedDuration(category.exercises);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: const Color(0xFF0D0F13),
      body: Column(
        children: [
          // 1. Header
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
                      _getLocalizedName(AppLocalizations.of(context)!),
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

          // 2. Scrollable content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // a) Hero card
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF111318),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          category.icon,
                          size: 48,
                          color: Color(category.accentColor),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          l10n.workoutWorkoutName(_getLocalizedName(l10n)),
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${l10n.workoutExerciseCount(category.exerciseCount)} \u00b7 ${l10n.workoutEstimatedMin(estimatedMin)}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF888888),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          onTap: () async {
                            HapticFeedback.mediumImpact();
                            await ref
                                .read(workoutProvider.notifier)
                                .startWorkout(category);
                            if (context.mounted) {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (_) => const ActiveWorkoutScreen(),
                                ),
                              );
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            height: 56,
                            decoration: BoxDecoration(
                              color: const Color(0xFF464B65),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              l10n.workoutStartWorkout,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // b) Section title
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

                  // c) Exercise list
                  ...List.generate(category.exercises.length, (i) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ExercisePreviewTile(
                        exercise: category.exercises[i],
                        index: i,
                      ),
                    );
                  }),

                  // d) Customize button
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: TextButton(
                        onPressed: () {
                          // Future feature
                        },
                        child: Text(
                          l10n.workoutCustomize,
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF464B65),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // e) Bottom padding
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
