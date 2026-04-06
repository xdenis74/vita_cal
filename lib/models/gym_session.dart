class GymSession {
  final String id;
  final String userId;
  final String? templateId;
  final String name;
  final DateTime startedAt;
  final DateTime? finishedAt;
  final int? durationSeconds;
  final double? totalVolume;
  final int totalSets;
  final String? notes;

  const GymSession({
    required this.id,
    required this.userId,
    this.templateId,
    required this.name,
    required this.startedAt,
    this.finishedAt,
    this.durationSeconds,
    this.totalVolume,
    this.totalSets = 0,
    this.notes,
  });

  bool get isActive => finishedAt == null;

  String get formattedDuration {
    final seconds =
        durationSeconds ?? DateTime.now().difference(startedAt).inSeconds;
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;
    if (h > 0) return '${h}h ${m}m';
    return '${m}m ${s}s';
  }

  factory GymSession.fromJson(Map<String, dynamic> json) {
    return GymSession(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      templateId: json['template_id'] as String?,
      name: json['name'] as String? ?? 'Antrenament',
      startedAt: DateTime.parse(json['started_at'] as String),
      finishedAt: json['finished_at'] != null
          ? DateTime.parse(json['finished_at'] as String)
          : null,
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
      totalVolume: (json['total_volume'] as num?)?.toDouble(),
      totalSets: (json['total_sets'] as num?)?.toInt() ?? 0,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        if (templateId != null) 'template_id': templateId,
        'name': name,
        'started_at': startedAt.toIso8601String(),
        if (finishedAt != null) 'finished_at': finishedAt!.toIso8601String(),
        if (durationSeconds != null) 'duration_seconds': durationSeconds,
        if (totalVolume != null) 'total_volume': totalVolume,
        'total_sets': totalSets,
        if (notes != null) 'notes': notes,
      };

  GymSession copyWith({
    String? templateId,
    String? name,
    DateTime? startedAt,
    DateTime? finishedAt,
    int? durationSeconds,
    double? totalVolume,
    int? totalSets,
    String? notes,
  }) {
    return GymSession(
      id: id,
      userId: userId,
      templateId: templateId ?? this.templateId,
      name: name ?? this.name,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      totalVolume: totalVolume ?? this.totalVolume,
      totalSets: totalSets ?? this.totalSets,
      notes: notes ?? this.notes,
    );
  }
}

class WorkoutSet {
  final String id;
  final String sessionId;
  final String exerciseId;
  final int setNumber;
  final String setType;
  final double? weight;
  final int? reps;
  final int? durationSeconds;
  final bool isCompleted;
  final bool isPr;
  final String? notes;

  const WorkoutSet({
    required this.id,
    required this.sessionId,
    required this.exerciseId,
    required this.setNumber,
    this.setType = 'normal',
    this.weight,
    this.reps,
    this.durationSeconds,
    this.isCompleted = false,
    this.isPr = false,
    this.notes,
  });

  String get setTypeLabel => switch (setType) {
        'warmup' => 'W',
        'dropset' => 'D',
        'failure' => 'F',
        _ => '$setNumber',
      };

  factory WorkoutSet.fromJson(Map<String, dynamic> json) {
    return WorkoutSet(
      id: json['id'] as String,
      sessionId: json['session_id'] as String,
      exerciseId: json['exercise_id'] as String,
      setNumber: (json['set_number'] as num?)?.toInt() ?? 1,
      setType: json['set_type'] as String? ?? 'normal',
      weight: (json['weight'] as num?)?.toDouble(),
      reps: (json['reps'] as num?)?.toInt(),
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
      isCompleted: json['is_completed'] as bool? ?? false,
      isPr: json['is_pr'] as bool? ?? false,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'session_id': sessionId,
        'exercise_id': exerciseId,
        'set_number': setNumber,
        'set_type': setType,
        if (weight != null) 'weight': weight,
        if (reps != null) 'reps': reps,
        if (durationSeconds != null) 'duration_seconds': durationSeconds,
        'is_completed': isCompleted,
        'is_pr': isPr,
        if (notes != null) 'notes': notes,
      };

  WorkoutSet copyWith({
    int? setNumber,
    String? setType,
    double? weight,
    int? reps,
    int? durationSeconds,
    bool? isCompleted,
    bool? isPr,
    String? notes,
  }) {
    return WorkoutSet(
      id: id,
      sessionId: sessionId,
      exerciseId: exerciseId,
      setNumber: setNumber ?? this.setNumber,
      setType: setType ?? this.setType,
      weight: weight ?? this.weight,
      reps: reps ?? this.reps,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      isCompleted: isCompleted ?? this.isCompleted,
      isPr: isPr ?? this.isPr,
      notes: notes ?? this.notes,
    );
  }
}

class PersonalRecord {
  final String id;
  final String userId;
  final String exerciseId;
  final int repCount;
  final double weight;
  final DateTime achievedAt;
  final String? sessionId;

  const PersonalRecord({
    required this.id,
    required this.userId,
    required this.exerciseId,
    required this.repCount,
    required this.weight,
    required this.achievedAt,
    this.sessionId,
  });

  factory PersonalRecord.fromJson(Map<String, dynamic> json) {
    return PersonalRecord(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      exerciseId: json['exercise_id'] as String,
      repCount: (json['rep_count'] as num?)?.toInt() ?? 1,
      weight: (json['weight'] as num?)?.toDouble() ?? 0,
      achievedAt: DateTime.parse(json['achieved_at'] as String),
      sessionId: json['session_id'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'exercise_id': exerciseId,
        'rep_count': repCount,
        'weight': weight,
        'achieved_at': achievedAt.toIso8601String(),
        if (sessionId != null) 'session_id': sessionId,
      };
}

class WorkoutTemplate {
  final String id;
  final String userId;
  final String name;
  final String? description;
  final String? folder;
  final List<TemplateExercise> exercises;
  final DateTime createdAt;
  final DateTime updatedAt;

  const WorkoutTemplate({
    required this.id,
    required this.userId,
    required this.name,
    this.description,
    this.folder,
    this.exercises = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory WorkoutTemplate.fromJson(Map<String, dynamic> json) {
    return WorkoutTemplate(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String? ?? 'Template',
      description: json['description'] as String?,
      folder: json['folder'] as String?,
      exercises: json['exercises'] != null
          ? (json['exercises'] as List<dynamic>)
              .map((e) =>
                  TemplateExercise.fromJson(e as Map<String, dynamic>))
              .toList()
          : [],
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'name': name,
        if (description != null) 'description': description,
        if (folder != null) 'folder': folder,
        'exercises': exercises.map((e) => e.toJson()).toList(),
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
      };

  WorkoutTemplate copyWith({
    String? name,
    String? description,
    String? folder,
    List<TemplateExercise>? exercises,
    DateTime? updatedAt,
  }) {
    return WorkoutTemplate(
      id: id,
      userId: userId,
      name: name ?? this.name,
      description: description ?? this.description,
      folder: folder ?? this.folder,
      exercises: exercises ?? this.exercises,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class TemplateExercise {
  final String exerciseId;
  final int targetSets;
  final String targetReps;
  final double? targetWeight;
  final int restSeconds;
  final String? notes;
  final int order;

  const TemplateExercise({
    required this.exerciseId,
    required this.targetSets,
    required this.targetReps,
    this.targetWeight,
    this.restSeconds = 90,
    this.notes,
    required this.order,
  });

  factory TemplateExercise.fromJson(Map<String, dynamic> json) {
    return TemplateExercise(
      exerciseId: json['exercise_id'] as String,
      targetSets: (json['target_sets'] as num?)?.toInt() ?? 3,
      targetReps: json['target_reps'] as String? ?? '10',
      targetWeight: (json['target_weight'] as num?)?.toDouble(),
      restSeconds: (json['rest_seconds'] as num?)?.toInt() ?? 90,
      notes: json['notes'] as String?,
      order: (json['order'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'exercise_id': exerciseId,
        'target_sets': targetSets,
        'target_reps': targetReps,
        if (targetWeight != null) 'target_weight': targetWeight,
        'rest_seconds': restSeconds,
        if (notes != null) 'notes': notes,
        'order': order,
      };

  TemplateExercise copyWith({
    String? exerciseId,
    int? targetSets,
    String? targetReps,
    double? targetWeight,
    int? restSeconds,
    String? notes,
    int? order,
  }) {
    return TemplateExercise(
      exerciseId: exerciseId ?? this.exerciseId,
      targetSets: targetSets ?? this.targetSets,
      targetReps: targetReps ?? this.targetReps,
      targetWeight: targetWeight ?? this.targetWeight,
      restSeconds: restSeconds ?? this.restSeconds,
      notes: notes ?? this.notes,
      order: order ?? this.order,
    );
  }
}
