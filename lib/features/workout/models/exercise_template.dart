import 'package:flutter/material.dart';

class ExerciseTemplate {
  final String id;
  final String nameKey;
  final String name;
  final String nameEn;
  final String muscleGroup;
  final List<String> muscles;
  final String equipment;
  final int defaultSets;
  final int defaultRepsMin;
  final int defaultRepsMax;
  final double? suggestedWeightKg;
  final int restSeconds;
  final String? notes;
  final bool isCardio;
  final int? durationMinutes;

  const ExerciseTemplate({
    required this.id,
    required this.nameKey,
    required this.name,
    required this.nameEn,
    required this.muscleGroup,
    required this.muscles,
    required this.equipment,
    required this.defaultSets,
    required this.defaultRepsMin,
    required this.defaultRepsMax,
    this.suggestedWeightKg,
    required this.restSeconds,
    this.notes,
    this.isCardio = false,
    this.durationMinutes,
  });
}

class WorkoutCategory {
  final String id;
  final String nameKey;
  final String name;
  final IconData icon;
  final int accentColor;
  final List<ExerciseTemplate> exercises;
  final String subtitleKey;

  const WorkoutCategory({
    required this.id,
    required this.nameKey,
    required this.name,
    required this.icon,
    required this.accentColor,
    required this.exercises,
    required this.subtitleKey,
  });

  int get exerciseCount => exercises.length;
}
