import 'package:flutter/material.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import '../models/exercise_template.dart';
import '../workout_colors.dart';

class ExercisePreviewTile extends StatelessWidget {
  final ExerciseTemplate exercise;
  final int index;
  final Color accentColor;

  const ExercisePreviewTile({
    super.key,
    required this.exercise,
    required this.index,
    this.accentColor = const Color(0xFF464B65),
  });

  String _localizedName(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    if (locale == 'ro') return exercise.name;
    return exercise.nameEn;
  }

  String _localizedMuscleGroup(AppLocalizations l10n) {
    return switch (exercise.muscleGroup) {
      'Piept' => l10n.workoutChest,
      'Spate' => l10n.workoutBack,
      'Picioare' => l10n.workoutLegs,
      'Umeri' => l10n.workoutShoulders,
      'Brațe' || 'Brate' => l10n.workoutArms,
      'Full Body' => l10n.workoutFullBody,
      'Cardio' => l10n.workoutCardio,
      _ => exercise.muscleGroup,
    };
  }

  static IconData _equipmentIcon(String equipment) {
    return switch (equipment) {
      'machine' => Icons.precision_manufacturing_rounded,
      'dumbbell' => Icons.fitness_center,
      'barbell' => Icons.fitness_center,
      'cable' => Icons.settings_input_component_rounded,
      'bodyweight' => Icons.self_improvement_rounded,
      'cardio' => Icons.directions_run_rounded,
      _ => Icons.fitness_center,
    };
  }

  static String _equipmentLabel(String equipment, bool isRo) {
    return switch (equipment) {
      'machine' => isRo ? 'Aparat' : 'Machine',
      'dumbbell' => isRo ? 'Gantere' : 'Dumbbell',
      'barbell' => isRo ? 'Bară' : 'Barbell',
      'cable' => isRo ? 'Cablu' : 'Cable',
      'bodyweight' => isRo ? 'Corp' : 'Bodyweight',
      'cardio' => 'Cardio',
      _ => equipment,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final c = WorkoutColors.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: Row(
              children: [
                // Number + equipment icon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: accentColor.withValues(alpha: 0.08),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _equipmentIcon(exercise.equipment),
                        size: 16,
                        color: accentColor.withValues(alpha: 0.7),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        '${index + 1}',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: accentColor.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _localizedName(context),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: c.primaryText,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          // Sets x reps
                          Text(
                            _buildDetailsText(l10n),
                            style: TextStyle(
                              fontSize: 11,
                              color: c.tertiaryText,
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Equipment pill
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: c.isDark
                                  ? Colors.white.withValues(alpha: 0.04)
                                  : Colors.black.withValues(alpha: 0.04),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              _equipmentLabel(exercise.equipment, isRo),
                              style: TextStyle(
                                fontSize: 9,
                                color: c.quaternaryText,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                // Muscle tag
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _localizedMuscleGroup(l10n),
                    style: TextStyle(
                      fontSize: 10,
                      color: accentColor.withValues(alpha: 0.7),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 68),
            child: Container(
              height: 1,
              color: c.divider,
            ),
          ),
        ],
      ),
    );
  }

  String _buildDetailsText(AppLocalizations l10n) {
    if (exercise.isCardio && exercise.durationMinutes != null) {
      return '${exercise.durationMinutes} min';
    }

    final repsRange = exercise.defaultRepsMin == exercise.defaultRepsMax
        ? '${exercise.defaultRepsMin}'
        : '${exercise.defaultRepsMin}-${exercise.defaultRepsMax}';

    var details =
        '${exercise.defaultSets} sets × $repsRange rep';

    if (exercise.suggestedWeightKg != null) {
      details += ' · ${exercise.suggestedWeightKg}kg';
    }

    return details;
  }
}
