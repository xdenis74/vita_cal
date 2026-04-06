import 'workout_program.dart';

class UserEnrollment {
  final String id;
  final String userId;
  final String programId;
  final DateTime startedAt;
  final int currentPhase;
  final int currentWeek;
  final int currentDay;
  final String status;
  final DateTime? completedAt;
  final String? notes;
  final WorkoutProgram? program;

  const UserEnrollment({
    required this.id,
    required this.userId,
    required this.programId,
    required this.startedAt,
    this.currentPhase = 1,
    this.currentWeek = 1,
    this.currentDay = 1,
    this.status = 'active',
    this.completedAt,
    this.notes,
    this.program,
  });

  bool get isActive => status == 'active';
  bool get isPaused => status == 'paused';
  bool get isCompleted => status == 'completed';

  factory UserEnrollment.fromJson(Map<String, dynamic> json) {
    return UserEnrollment(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      programId: json['program_id'] as String,
      startedAt: DateTime.parse(json['started_at'] as String),
      currentPhase: (json['current_phase'] as num?)?.toInt() ?? 1,
      currentWeek: (json['current_week'] as num?)?.toInt() ?? 1,
      currentDay: (json['current_day'] as num?)?.toInt() ?? 1,
      status: json['status'] as String? ?? 'active',
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'] as String)
          : null,
      notes: json['notes'] as String?,
      program: json['workout_programs'] != null
          ? WorkoutProgram.fromJson(
              json['workout_programs'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'program_id': programId,
        'started_at': startedAt.toIso8601String(),
        'current_phase': currentPhase,
        'current_week': currentWeek,
        'current_day': currentDay,
        'status': status,
        'completed_at': completedAt?.toIso8601String(),
        'notes': notes,
      };

  UserEnrollment copyWith({
    String? id,
    String? userId,
    String? programId,
    DateTime? startedAt,
    int? currentPhase,
    int? currentWeek,
    int? currentDay,
    String? status,
    DateTime? completedAt,
    String? notes,
    WorkoutProgram? program,
  }) {
    return UserEnrollment(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      programId: programId ?? this.programId,
      startedAt: startedAt ?? this.startedAt,
      currentPhase: currentPhase ?? this.currentPhase,
      currentWeek: currentWeek ?? this.currentWeek,
      currentDay: currentDay ?? this.currentDay,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
      notes: notes ?? this.notes,
      program: program ?? this.program,
    );
  }
}

class ProgramWorkoutLog {
  final String id;
  final String enrollmentId;
  final String? sessionId;
  final String programDayId;
  final int phaseNumber;
  final int weekNumber;
  final int dayNumber;
  final DateTime completedAt;

  const ProgramWorkoutLog({
    required this.id,
    required this.enrollmentId,
    this.sessionId,
    required this.programDayId,
    required this.phaseNumber,
    required this.weekNumber,
    required this.dayNumber,
    required this.completedAt,
  });

  factory ProgramWorkoutLog.fromJson(Map<String, dynamic> json) {
    return ProgramWorkoutLog(
      id: json['id'] as String,
      enrollmentId: json['enrollment_id'] as String,
      sessionId: json['session_id'] as String?,
      programDayId: json['program_day_id'] as String,
      phaseNumber: (json['phase_number'] as num).toInt(),
      weekNumber: (json['week_number'] as num).toInt(),
      dayNumber: (json['day_number'] as num).toInt(),
      completedAt: DateTime.parse(json['completed_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'enrollment_id': enrollmentId,
        'session_id': sessionId,
        'program_day_id': programDayId,
        'phase_number': phaseNumber,
        'week_number': weekNumber,
        'day_number': dayNumber,
        'completed_at': completedAt.toIso8601String(),
      };
}
