class WorkoutProgram {
  final String id;
  final String name;
  final String? nameEn;
  final String description;
  final String? descriptionEn;
  final String goal;
  final String genderTarget;
  final String difficulty;
  final int durationWeeks;
  final int sessionsPerWeek;
  final List<String> equipmentNeeded;
  final String? imageUrl;
  final List<String> tags;
  final bool isActive;
  final int sortOrder;
  final List<ProgramPhase> phases;

  const WorkoutProgram({
    required this.id,
    required this.name,
    this.nameEn,
    required this.description,
    this.descriptionEn,
    required this.goal,
    this.genderTarget = 'all',
    this.difficulty = 'intermediate',
    required this.durationWeeks,
    required this.sessionsPerWeek,
    this.equipmentNeeded = const [],
    this.imageUrl,
    this.tags = const [],
    this.isActive = true,
    this.sortOrder = 0,
    this.phases = const [],
  });

  factory WorkoutProgram.fromJson(Map<String, dynamic> json) {
    return WorkoutProgram(
      id: json['id'] as String,
      name: json['name'] as String,
      nameEn: json['name_en'] as String?,
      description: json['description'] as String,
      descriptionEn: json['description_en'] as String?,
      goal: json['goal'] as String,
      genderTarget: json['gender_target'] as String? ?? 'all',
      difficulty: json['difficulty'] as String? ?? 'intermediate',
      durationWeeks: (json['duration_weeks'] as num).toInt(),
      sessionsPerWeek: (json['sessions_per_week'] as num).toInt(),
      equipmentNeeded: (json['equipment_needed'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      imageUrl: json['image_url'] as String?,
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      isActive: json['is_active'] as bool? ?? true,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      phases: (json['phases'] as List<dynamic>?)
              ?.map((e) => ProgramPhase.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'name_en': nameEn,
        'description': description,
        'description_en': descriptionEn,
        'goal': goal,
        'gender_target': genderTarget,
        'difficulty': difficulty,
        'duration_weeks': durationWeeks,
        'sessions_per_week': sessionsPerWeek,
        'equipment_needed': equipmentNeeded,
        'image_url': imageUrl,
        'tags': tags,
        'is_active': isActive,
        'sort_order': sortOrder,
      };

  WorkoutProgram copyWith({List<ProgramPhase>? phases}) {
    return WorkoutProgram(
      id: id,
      name: name,
      nameEn: nameEn,
      description: description,
      descriptionEn: descriptionEn,
      goal: goal,
      genderTarget: genderTarget,
      difficulty: difficulty,
      durationWeeks: durationWeeks,
      sessionsPerWeek: sessionsPerWeek,
      equipmentNeeded: equipmentNeeded,
      imageUrl: imageUrl,
      tags: tags,
      isActive: isActive,
      sortOrder: sortOrder,
      phases: phases ?? this.phases,
    );
  }

  String get difficultyDisplay {
    switch (difficulty) {
      case 'beginner':
        return 'Incepator';
      case 'intermediate':
        return 'Intermediar';
      case 'advanced':
        return 'Avansat';
      default:
        return difficulty;
    }
  }

  String get genderDisplay {
    switch (genderTarget) {
      case 'feminin':
        return 'Femei';
      case 'masculin':
        return 'Barbati';
      default:
        return 'Unisex';
    }
  }

  String get goalDisplay {
    switch (goal) {
      case 'remodelare':
        return 'Remodelare';
      case 'masa':
        return 'Masa Musculara';
      case 'performanta':
        return 'Performanta';
      case 'slabesc':
        return 'Ardere Grasimi';
      case 'mentin':
        return 'Mentinere';
      case 'longevitate':
        return 'Longevitate';
      default:
        return goal;
    }
  }
}

class ProgramPhase {
  final String id;
  final String programId;
  final String name;
  final String? nameEn;
  final int phaseNumber;
  final int durationWeeks;
  final String? description;
  final List<ProgramDay> days;

  const ProgramPhase({
    required this.id,
    required this.programId,
    required this.name,
    this.nameEn,
    required this.phaseNumber,
    required this.durationWeeks,
    this.description,
    this.days = const [],
  });

  factory ProgramPhase.fromJson(Map<String, dynamic> json) {
    return ProgramPhase(
      id: json['id'] as String,
      programId: json['program_id'] as String,
      name: json['name'] as String,
      nameEn: json['name_en'] as String?,
      phaseNumber: (json['phase_number'] as num).toInt(),
      durationWeeks: (json['duration_weeks'] as num).toInt(),
      description: json['description'] as String?,
      days: (json['days'] as List<dynamic>?)
              ?.map((e) => ProgramDay.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'program_id': programId,
        'name': name,
        'name_en': nameEn,
        'phase_number': phaseNumber,
        'duration_weeks': durationWeeks,
        'description': description,
      };

  ProgramPhase copyWith({List<ProgramDay>? days}) {
    return ProgramPhase(
      id: id,
      programId: programId,
      name: name,
      nameEn: nameEn,
      phaseNumber: phaseNumber,
      durationWeeks: durationWeeks,
      description: description,
      days: days ?? this.days,
    );
  }
}

class ProgramDay {
  final String id;
  final String phaseId;
  final int dayNumber;
  final String name;
  final String? nameEn;
  final String dayType;
  final String? notes;
  final int? estimatedDurationMin;
  final List<ProgramExercise> exercises;

  const ProgramDay({
    required this.id,
    required this.phaseId,
    required this.dayNumber,
    required this.name,
    this.nameEn,
    this.dayType = 'training',
    this.notes,
    this.estimatedDurationMin,
    this.exercises = const [],
  });

  bool get isTraining => dayType == 'training';
  bool get isRest => dayType == 'rest';

  factory ProgramDay.fromJson(Map<String, dynamic> json) {
    return ProgramDay(
      id: json['id'] as String,
      phaseId: json['phase_id'] as String,
      dayNumber: (json['day_number'] as num).toInt(),
      name: json['name'] as String,
      nameEn: json['name_en'] as String?,
      dayType: json['day_type'] as String? ?? 'training',
      notes: json['notes'] as String?,
      estimatedDurationMin: (json['estimated_duration_min'] as num?)?.toInt(),
      exercises: (json['exercises'] as List<dynamic>?)
              ?.map(
                  (e) => ProgramExercise.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'phase_id': phaseId,
        'day_number': dayNumber,
        'name': name,
        'name_en': nameEn,
        'day_type': dayType,
        'notes': notes,
        'estimated_duration_min': estimatedDurationMin,
      };

  ProgramDay copyWith({List<ProgramExercise>? exercises}) {
    return ProgramDay(
      id: id,
      phaseId: phaseId,
      dayNumber: dayNumber,
      name: name,
      nameEn: nameEn,
      dayType: dayType,
      notes: notes,
      estimatedDurationMin: estimatedDurationMin,
      exercises: exercises ?? this.exercises,
    );
  }
}

class ProgramExercise {
  final String id;
  final String programDayId;
  final String exerciseId;
  final int exerciseOrder;
  final int targetSets;
  final String targetReps;
  final double? targetRpe;
  final int restSeconds;
  final int? supersetGroup;
  final String? notes;
  final String? notesEn;
  final String? progressionRule;

  const ProgramExercise({
    required this.id,
    required this.programDayId,
    required this.exerciseId,
    required this.exerciseOrder,
    this.targetSets = 3,
    this.targetReps = '10',
    this.targetRpe,
    this.restSeconds = 90,
    this.supersetGroup,
    this.notes,
    this.notesEn,
    this.progressionRule,
  });

  factory ProgramExercise.fromJson(Map<String, dynamic> json) {
    return ProgramExercise(
      id: json['id'] as String,
      programDayId: json['program_day_id'] as String,
      exerciseId: json['exercise_id'] as String,
      exerciseOrder: (json['exercise_order'] as num).toInt(),
      targetSets: (json['target_sets'] as num?)?.toInt() ?? 3,
      targetReps: json['target_reps'] as String? ?? '10',
      targetRpe: (json['target_rpe'] as num?)?.toDouble(),
      restSeconds: (json['rest_seconds'] as num?)?.toInt() ?? 90,
      supersetGroup: (json['superset_group'] as num?)?.toInt(),
      notes: json['notes'] as String?,
      notesEn: json['notes_en'] as String?,
      progressionRule: json['progression_rule'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'program_day_id': programDayId,
        'exercise_id': exerciseId,
        'exercise_order': exerciseOrder,
        'target_sets': targetSets,
        'target_reps': targetReps,
        'target_rpe': targetRpe,
        'rest_seconds': restSeconds,
        'superset_group': supersetGroup,
        'notes': notes,
        'notes_en': notesEn,
        'progression_rule': progressionRule,
      };
}
