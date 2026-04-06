import 'package:flutter/material.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import '../models/exercise_template.dart';

class ExercisePreviewTile extends StatelessWidget {
  final ExerciseTemplate exercise;
  final int index;

  const ExercisePreviewTile({
    super.key,
    required this.exercise,
    required this.index,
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF1E2128),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF464B65),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _localizedName(context),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _buildDetailsText(l10n),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF888888),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E2640),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _localizedMuscleGroup(l10n),
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF6B7AAA),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(left: 56),
          child: Divider(
            height: 1,
            thickness: 1,
            color: Color(0xFF1A1D24),
          ),
        ),
      ],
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
        '${exercise.defaultSets} ${l10n.workoutSets.toLowerCase()} \u00d7 $repsRange rep';

    if (exercise.suggestedWeightKg != null) {
      details += ' \u00b7 ${exercise.suggestedWeightKg}kg';
    }

    return details;
  }
}
