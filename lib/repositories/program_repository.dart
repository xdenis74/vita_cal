import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/workout_program.dart';
import '../models/user_enrollment.dart';

class ProgramRepository {
  final SupabaseClient _client;

  ProgramRepository(this._client);

  // ── Program Catalog ──

  Future<List<WorkoutProgram>> getPrograms({
    String? goal,
    String? gender,
  }) async {
    var query = _client
        .from('workout_programs')
        .select()
        .eq('is_active', true);

    if (goal != null) {
      query = query.eq('goal', goal);
    }

    final data = await query.order('sort_order');
    final programs = (data as List)
        .map((json) => WorkoutProgram.fromJson(json as Map<String, dynamic>))
        .toList();

    // Filter by gender: show programs that match the user's gender OR are 'all'
    if (gender != null) {
      return programs
          .where((p) => p.genderTarget == gender || p.genderTarget == 'all')
          .toList();
    }
    return programs;
  }

  Future<List<WorkoutProgram>> getAllPrograms() async {
    final data = await _client
        .from('workout_programs')
        .select()
        .eq('is_active', true)
        .order('sort_order');
    return (data as List)
        .map((json) => WorkoutProgram.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<WorkoutProgram> getProgramWithDetails(String programId) async {
    // Get program
    final programData = await _client
        .from('workout_programs')
        .select()
        .eq('id', programId)
        .maybeSingle();

    if (programData == null) throw Exception('Program not found');

    // Get phases
    final phasesData = await _client
        .from('program_phases')
        .select()
        .eq('program_id', programId)
        .order('phase_number');

    final phases = <ProgramPhase>[];
    for (final phaseJson in phasesData) {
      final phaseId = phaseJson['id'] as String;

      // Get days for this phase
      final daysData = await _client
          .from('program_days')
          .select()
          .eq('phase_id', phaseId)
          .order('day_number');

      final days = <ProgramDay>[];
      for (final dayJson in daysData) {
        final dayId = dayJson['id'] as String;

        // Get exercises for this day
        final exercisesData = await _client
            .from('program_exercises')
            .select('*, exercise_library(*)')
            .eq('program_day_id', dayId)
            .order('exercise_order');

        final exercises = (exercisesData as List)
            .map((e) =>
                ProgramExercise.fromJson(e as Map<String, dynamic>))
            .toList();

        days.add(ProgramDay.fromJson(dayJson).copyWith(exercises: exercises));
      }

      phases.add(ProgramPhase.fromJson(phaseJson).copyWith(days: days));
    }

    return WorkoutProgram.fromJson(programData).copyWith(phases: phases);
  }

  // ── Enrollment ──

  Future<UserEnrollment?> getActiveEnrollment(String userId) async {
    final data = await _client
        .from('user_program_enrollment')
        .select('*, workout_programs(*)')
        .eq('user_id', userId)
        .eq('status', 'active')
        .maybeSingle();

    if (data == null) return null;
    return UserEnrollment.fromJson(data);
  }

  Future<UserEnrollment> enrollInProgram(
      String userId, String programId) async {
    // Abandon any existing active enrollment
    await _client
        .from('user_program_enrollment')
        .update({'status': 'abandoned'})
        .eq('user_id', userId)
        .eq('status', 'active');

    final data = await _client
        .from('user_program_enrollment')
        .insert({
          'user_id': userId,
          'program_id': programId,
          'current_phase': 1,
          'current_week': 1,
          'current_day': 1,
          'status': 'active',
        })
        .select('*, workout_programs(*)')
        .maybeSingle();

    if (data == null) throw Exception('Failed to enroll in program');

    return UserEnrollment.fromJson(data);
  }

  Future<void> updateEnrollmentProgress(
    String enrollmentId, {
    int? phase,
    int? week,
    int? day,
    String? status,
  }) async {
    final updates = <String, dynamic>{};
    if (phase != null) updates['current_phase'] = phase;
    if (week != null) updates['current_week'] = week;
    if (day != null) updates['current_day'] = day;
    if (status != null) updates['status'] = status;
    if (status == 'completed') {
      updates['completed_at'] = DateTime.now().toIso8601String();
    }

    await _client
        .from('user_program_enrollment')
        .update(updates)
        .eq('id', enrollmentId);
  }

  Future<void> abandonEnrollment(String enrollmentId) async {
    await _client
        .from('user_program_enrollment')
        .update({'status': 'abandoned'})
        .eq('id', enrollmentId);
  }

  // ── Program Workout Logs ──

  Future<void> logProgramWorkout({
    required String enrollmentId,
    required String sessionId,
    required String programDayId,
    required int phaseNumber,
    required int weekNumber,
    required int dayNumber,
  }) async {
    await _client.from('program_workout_log').upsert({
      'enrollment_id': enrollmentId,
      'session_id': sessionId,
      'program_day_id': programDayId,
      'phase_number': phaseNumber,
      'week_number': weekNumber,
      'day_number': dayNumber,
      'completed_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<ProgramWorkoutLog>> getLogsForEnrollment(
      String enrollmentId) async {
    final data = await _client
        .from('program_workout_log')
        .select()
        .eq('enrollment_id', enrollmentId)
        .order('completed_at');

    return (data as List)
        .map((json) =>
            ProgramWorkoutLog.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<int> getCompletedDaysCount(String enrollmentId) async {
    final data = await _client
        .from('program_workout_log')
        .select('id')
        .eq('enrollment_id', enrollmentId);
    return (data as List).length;
  }

  // ── Helper: Get program day for starting a workout ──

  Future<ProgramDay?> getProgramDay(String phaseId, int dayNumber) async {
    final dayData = await _client
        .from('program_days')
        .select()
        .eq('phase_id', phaseId)
        .eq('day_number', dayNumber)
        .maybeSingle();

    if (dayData == null) return null;

    final dayId = dayData['id'] as String;
    final exercisesData = await _client
        .from('program_exercises')
        .select('*, exercise_library(*)')
        .eq('program_day_id', dayId)
        .order('exercise_order');

    final exercises = (exercisesData as List)
        .map((e) => ProgramExercise.fromJson(e as Map<String, dynamic>))
        .toList();

    return ProgramDay.fromJson(dayData).copyWith(exercises: exercises);
  }

  Future<ProgramPhase?> getPhase(String programId, int phaseNumber) async {
    final data = await _client
        .from('program_phases')
        .select()
        .eq('program_id', programId)
        .eq('phase_number', phaseNumber)
        .maybeSingle();

    if (data == null) return null;
    return ProgramPhase.fromJson(data);
  }
}
