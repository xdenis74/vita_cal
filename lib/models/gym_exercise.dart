import 'package:flutter/material.dart';

class GymExercise {
  final String id;
  final String name;
  final String? nameEn;
  final String muscleGroup;
  final String equipment;
  final String? instructions;
  final String? instructionsEn;
  final String? musclesPrimary;
  final String? musclesSecondary;
  final String? tips;
  final String? tipsEn;
  final String? commonMistakes;
  final String? commonMistakesEn;
  final bool isCustom;
  final String? createdBy;

  const GymExercise({
    required this.id,
    required this.name,
    this.nameEn,
    required this.muscleGroup,
    required this.equipment,
    this.instructions,
    this.instructionsEn,
    this.musclesPrimary,
    this.musclesSecondary,
    this.tips,
    this.tipsEn,
    this.commonMistakes,
    this.commonMistakesEn,
    this.isCustom = false,
    this.createdBy,
  });

  factory GymExercise.fromJson(Map<String, dynamic> json) {
    return GymExercise(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      nameEn: json['name_en'] as String?,
      muscleGroup: json['muscle_group'] as String? ?? 'full_body',
      equipment: json['equipment'] as String? ?? 'bodyweight',
      instructions: json['instructions'] as String?,
      instructionsEn: json['instructions_en'] as String?,
      musclesPrimary: json['muscles_primary'] as String?,
      musclesSecondary: json['muscles_secondary'] as String?,
      tips: json['tips'] as String?,
      tipsEn: json['tips_en'] as String?,
      commonMistakes: json['common_mistakes'] as String?,
      commonMistakesEn: json['common_mistakes_en'] as String?,
      isCustom: json['is_custom'] as bool? ?? false,
      createdBy: json['created_by'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        if (nameEn != null) 'name_en': nameEn,
        'muscle_group': muscleGroup,
        'equipment': equipment,
        if (instructions != null) 'instructions': instructions,
        'is_custom': isCustom,
        if (createdBy != null) 'created_by': createdBy,
      };

  GymExercise copyWith({
    String? name,
    String? nameEn,
    String? muscleGroup,
    String? equipment,
    String? instructions,
    bool? isCustom,
    String? createdBy,
  }) {
    return GymExercise(
      id: id,
      name: name ?? this.name,
      nameEn: nameEn ?? this.nameEn,
      muscleGroup: muscleGroup ?? this.muscleGroup,
      equipment: equipment ?? this.equipment,
      instructions: instructions ?? this.instructions,
      instructionsEn: instructionsEn,
      musclesPrimary: musclesPrimary,
      musclesSecondary: musclesSecondary,
      tips: tips,
      tipsEn: tipsEn,
      commonMistakes: commonMistakes,
      commonMistakesEn: commonMistakesEn,
      isCustom: isCustom ?? this.isCustom,
      createdBy: createdBy ?? this.createdBy,
    );
  }

  bool get hasDetails =>
      instructions != null ||
      musclesPrimary != null ||
      tips != null ||
      commonMistakes != null;

  String get muscleGroupDisplay => switch (muscleGroup) {
        'chest' => 'Piept',
        'back' => 'Spate',
        'shoulders' => 'Umeri',
        'biceps' => 'Biceps',
        'triceps' => 'Triceps',
        'legs' => 'Picioare',
        'core' => 'Abdomen',
        'cardio' => 'Cardio',
        'full_body' => 'Full Body',
        _ => muscleGroup,
      };

  String get equipmentDisplay => switch (equipment) {
        'barbell' => 'Bara',
        'dumbbell' => 'Gantere',
        'machine' => 'Aparat',
        'cable' => 'Cablu',
        'bodyweight' => 'Corp',
        'kettlebell' => 'Kettlebell',
        'band' => 'Banda',
        _ => equipment,
      };

  IconData get muscleGroupIcon => switch (muscleGroup) {
        'chest' => Icons.fitness_center,
        'back' => Icons.accessibility_new,
        'shoulders' => Icons.sports_gymnastics,
        'biceps' => Icons.front_hand,
        'triceps' => Icons.front_hand_outlined,
        'legs' => Icons.directions_walk,
        'core' => Icons.self_improvement,
        'cardio' => Icons.favorite,
        'full_body' => Icons.sports_martial_arts,
        _ => Icons.fitness_center,
      };

  Color get muscleGroupColor => switch (muscleGroup) {
        'chest' => const Color(0xFF5C6BC0),
        'back' => const Color(0xFF26A69A),
        'shoulders' => const Color(0xFFFF7043),
        'biceps' => const Color(0xFFAB47BC),
        'triceps' => const Color(0xFF7E57C2),
        'legs' => const Color(0xFF66BB6A),
        'core' => const Color(0xFFFFCA28),
        'cardio' => const Color(0xFFEF5350),
        'full_body' => const Color(0xFF42A5F5),
        _ => const Color(0xFF78909C),
      };
}
