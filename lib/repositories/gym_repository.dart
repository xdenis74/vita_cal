import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/gym_exercise.dart';
import '../models/gym_session.dart';

class GymRepository {
  final SupabaseClient _client;

  GymRepository(this._client);

  // ── Exercise Library ──

  /// Get all exercises, optionally filtered by muscle group
  Future<List<GymExercise>> getExercises({String? muscleGroup}) async {
    var query = _client.from('exercise_library').select();
    if (muscleGroup != null) {
      query = query.eq('muscle_group', muscleGroup);
    }
    final data = await query.order('name');
    return (data as List)
        .map((json) => GymExercise.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Search exercises by name
  Future<List<GymExercise>> searchExercises(String query) async {
    final sanitized = query.replaceAll(RegExp(r'[%_\\]'), '');
    if (sanitized.isEmpty) return [];
    final data = await _client
        .from('exercise_library')
        .select()
        .ilike('name', '%$sanitized%')
        .order('name')
        .limit(20);
    return (data as List)
        .map((json) => GymExercise.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Create a custom exercise
  Future<GymExercise> createExercise(GymExercise exercise) async {
    final data = await _client
        .from('exercise_library')
        .insert(exercise.toJson())
        .select()
        .maybeSingle();
    if (data == null) throw Exception('Failed to create exercise');
    return GymExercise.fromJson(data);
  }

  // ── Workout Templates ──

  /// Get all templates for a user
  Future<List<WorkoutTemplate>> getTemplates(String userId) async {
    final data = await _client
        .from('workout_templates')
        .select('*, workout_template_exercises(*)')
        .eq('user_id', userId)
        .order('name');
    return (data as List)
        .map((json) => WorkoutTemplate.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Create a template
  Future<WorkoutTemplate> createTemplate(WorkoutTemplate template) async {
    final data = await _client
        .from('workout_templates')
        .insert(template.toJson())
        .select()
        .maybeSingle();

    if (data == null) throw Exception('Failed to create template');

    if (template.exercises.isNotEmpty) {
      final templateId = data['id'] as String;
      final exercisesData = template.exercises
          .map((e) => e.toJson()..['template_id'] = templateId)
          .toList();
      await _client.from('workout_template_exercises').insert(exercisesData);
    }

    return WorkoutTemplate.fromJson(data);
  }

  /// Update a template
  Future<void> updateTemplate(WorkoutTemplate template) async {
    await _client
        .from('workout_templates')
        .update(template.toJson())
        .eq('id', template.id);
  }

  /// Delete a template
  Future<void> deleteTemplate(String templateId) async {
    await _client
        .from('workout_templates')
        .delete()
        .eq('id', templateId);
  }

  // ── Workout Sessions ──

  /// Start a new workout session (returns created session)
  Future<GymSession> startSession({
    required String userId,
    required String name,
    String? templateId,
  }) async {
    final data = await _client
        .from('workout_sessions')
        .insert({
          'user_id': userId,
          'name': name,
          'template_id': templateId,
          'started_at': DateTime.now().toUtc().toIso8601String(),
        })
        .select()
        .maybeSingle();
    if (data == null) throw Exception('Failed to start session');
    return GymSession.fromJson(data);
  }

  /// Get active (in-progress) session for user
  Future<GymSession?> getActiveSession(String userId) async {
    final data = await _client
        .from('workout_sessions')
        .select()
        .eq('user_id', userId)
        .filter('finished_at', 'is', 'null')
        .order('started_at', ascending: false)
        .limit(1)
        .maybeSingle();
    if (data == null) return null;
    return GymSession.fromJson(data);
  }

  /// Finish a session (calculate duration, total volume)
  Future<GymSession> finishSession(String sessionId) async {
    // Get the session to compute duration
    final session = await _client
        .from('workout_sessions')
        .select()
        .eq('id', sessionId)
        .maybeSingle();

    if (session == null) throw Exception('Session not found');

    final startedAt = DateTime.parse(session['started_at'] as String);
    final now = DateTime.now().toUtc();
    final durationSeconds = now.difference(startedAt).inSeconds;

    // Get all completed sets for this session to compute volume
    final setsData = await _client
        .from('workout_sets')
        .select()
        .eq('session_id', sessionId)
        .eq('is_completed', true);

    final sets = setsData as List;
    double totalVolume = 0;
    for (final s in sets) {
      final weight = (s['weight'] as num?)?.toDouble() ?? 0;
      final reps = (s['reps'] as num?)?.toInt() ?? 0;
      totalVolume += weight * reps;
    }
    final totalSets = sets.length;

    final updated = await _client
        .from('workout_sessions')
        .update({
          'finished_at': now.toIso8601String(),
          'duration_seconds': durationSeconds,
          'total_volume': totalVolume,
          'total_sets': totalSets,
        })
        .eq('id', sessionId)
        .select()
        .maybeSingle();

    if (updated == null) throw Exception('Failed to finish session');

    return GymSession.fromJson(updated);
  }

  /// Delete/cancel a session
  Future<void> deleteSession(String sessionId) async {
    await _client
        .from('workout_sessions')
        .delete()
        .eq('id', sessionId);
  }

  /// Get session history for user (paginated, most recent first)
  Future<List<GymSession>> getSessionHistory(
    String userId, {
    int limit = 20,
    int offset = 0,
  }) async {
    final data = await _client
        .from('workout_sessions')
        .select()
        .eq('user_id', userId)
        .not('finished_at', 'is', null)
        .order('started_at', ascending: false)
        .range(offset, offset + limit - 1);
    return (data as List)
        .map((json) => GymSession.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Get session with all its sets
  Future<GymSession> getSessionWithSets(String sessionId) async {
    final data = await _client
        .from('workout_sessions')
        .select('*, workout_sets(*, exercise_library(*))')
        .eq('id', sessionId)
        .maybeSingle();
    if (data == null) throw Exception('Session not found');
    return GymSession.fromJson(data);
  }

  // ── Workout Sets ──

  /// Get all sets for a session, ordered by exercise then set number
  Future<List<WorkoutSet>> getSetsForSession(String sessionId) async {
    final data = await _client
        .from('workout_sets')
        .select('*, exercise_library(*)')
        .eq('session_id', sessionId)
        .order('exercise_id')
        .order('set_number');
    return (data as List)
        .map((json) => WorkoutSet.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Add a set to a session
  Future<WorkoutSet> addSet(WorkoutSet set) async {
    final data = await _client
        .from('workout_sets')
        .insert(set.toJson())
        .select()
        .maybeSingle();
    if (data == null) throw Exception('Failed to add set');
    return WorkoutSet.fromJson(data);
  }

  /// Update a set (weight, reps, completion)
  Future<void> updateSet(WorkoutSet set) async {
    await _client
        .from('workout_sets')
        .update(set.toJson())
        .eq('id', set.id);
  }

  /// Delete a set
  Future<void> deleteSet(String setId) async {
    await _client
        .from('workout_sets')
        .delete()
        .eq('id', setId);
  }

  /// Complete a set (mark as completed, check for PR)
  Future<bool> completeSet(String setId, double? weight, int? reps) async {
    final updateData = <String, dynamic>{
      'is_completed': true,
    };
    if (weight != null) updateData['weight'] = weight;
    if (reps != null) updateData['reps'] = reps;

    final data = await _client
        .from('workout_sets')
        .update(updateData)
        .eq('id', setId)
        .select('*, workout_sessions(*)')
        .maybeSingle();

    if (data == null) throw Exception('Failed to complete set');

    // Check for PR if weight and reps are provided
    if (weight != null && reps != null && weight > 0 && reps > 0) {
      final userId = data['workout_sessions']?['user_id'] as String?;
      final exerciseId = data['exercise_id'] as String?;
      if (userId != null && exerciseId != null) {
        return checkAndUpdatePR(
          userId: userId,
          exerciseId: exerciseId,
          reps: reps,
          weight: weight,
          sessionId: data['session_id'] as String?,
        );
      }
    }
    return false;
  }

  // ── Personal Records ──

  /// Get all PRs for a user for a specific exercise
  Future<List<PersonalRecord>> getPRsForExercise(
    String userId,
    String exerciseId,
  ) async {
    final data = await _client
        .from('personal_records')
        .select('*, exercise_library(*)')
        .eq('user_id', userId)
        .eq('exercise_id', exerciseId)
        .order('rep_count');
    return (data as List)
        .map((json) => PersonalRecord.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Get all PRs for a user
  Future<List<PersonalRecord>> getAllPRs(String userId) async {
    final data = await _client
        .from('personal_records')
        .select('*, exercise_library(*)')
        .eq('user_id', userId)
        .order('updated_at', ascending: false);
    return (data as List)
        .map((json) => PersonalRecord.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Check and update PR if the current set is a new record.
  /// Returns true if a new PR was set.
  Future<bool> checkAndUpdatePR({
    required String userId,
    required String exerciseId,
    required int reps,
    required double weight,
    String? sessionId,
  }) async {
    // Check if there's an existing PR for this exercise at this rep count
    final existing = await _client
        .from('personal_records')
        .select()
        .eq('user_id', userId)
        .eq('exercise_id', exerciseId)
        .eq('rep_count', reps)
        .maybeSingle();

    // Only update if new weight is greater than existing
    if (existing != null) {
      final existingWeight = (existing['weight'] as num?)?.toDouble() ?? 0;
      if (weight <= existingWeight) return false;
    }

    // Upsert the new PR
    await _client.from('personal_records').upsert(
      {
        'user_id': userId,
        'exercise_id': exerciseId,
        'rep_count': reps,
        'weight': weight,
        'session_id': sessionId,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      },
      onConflict: 'user_id,exercise_id,rep_count',
    );

    return true;
  }

  // ── Exercise History ──

  /// Get history of all sets for an exercise (for charts)
  Future<List<Map<String, dynamic>>> getExerciseHistory(
    String userId,
    String exerciseId,
  ) async {
    final data = await _client
        .from('workout_sets')
        .select('*, workout_sessions!inner(*)')
        .eq('exercise_id', exerciseId)
        .eq('workout_sessions.user_id', userId)
        .eq('is_completed', true)
        .order('workout_sessions.started_at', referencedTable: 'workout_sessions')
        .order('set_number');
    return (data as List).cast<Map<String, dynamic>>();
  }

  /// Get the "previous" workout data for an exercise (what weight/reps last time)
  Future<List<WorkoutSet>> getPreviousSetsForExercise(
    String userId,
    String exerciseId,
  ) async {
    try {
      // Step 1: Find session IDs that have this exercise
      final setsData = await _client
          .from('workout_sets')
          .select('session_id')
          .eq('exercise_id', exerciseId);
      final sessionIds = (setsData as List)
          .map((e) => e['session_id'] as String)
          .toSet()
          .toList();

      if (sessionIds.isEmpty) return [];

      // Step 2: Find the most recent completed session
      final sessions = await _client
          .from('workout_sessions')
          .select('id, started_at')
          .eq('user_id', userId)
          .not('finished_at', 'is', null)
          .order('started_at', ascending: false);

      // Find first session that's in our sessionIds
      String? matchedSessionId;
      for (final s in (sessions as List)) {
        if (sessionIds.contains(s['id'])) {
          matchedSessionId = s['id'] as String;
          break;
        }
      }

      if (matchedSessionId == null) return [];

      // Step 3: Get the sets
      final data = await _client
          .from('workout_sets')
          .select()
          .eq('session_id', matchedSessionId)
          .eq('exercise_id', exerciseId)
          .eq('is_completed', true)
          .order('set_number');

      return (data as List)
          .map((json) => WorkoutSet.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // Don't crash if previous sets can't be loaded
      debugPrint('getPreviousSetsForExercise error: $e');
      return [];
    }
  }

  // ── Stats ──

  /// Get total workouts count
  Future<int> getTotalWorkouts(String userId) async {
    final data = await _client
        .from('workout_sessions')
        .select('id')
        .eq('user_id', userId)
        .not('finished_at', 'is', null);
    return (data as List).length;
  }

  /// Get total volume lifted (all time)
  Future<double> getTotalVolume(String userId) async {
    final data = await _client
        .from('workout_sessions')
        .select('total_volume')
        .eq('user_id', userId)
        .not('finished_at', 'is', null);
    final sessions = data as List;
    if (sessions.isEmpty) return 0;
    return sessions.fold<double>(
      0,
      (sum, s) => sum + ((s['total_volume'] as num?)?.toDouble() ?? 0),
    );
  }

  /// Get workout streak (consecutive days with workouts)
  Future<int> getWorkoutStreak(String userId) async {
    final data = await _client
        .from('workout_sessions')
        .select('started_at')
        .eq('user_id', userId)
        .not('finished_at', 'is', null)
        .order('started_at', ascending: false);

    final sessions = data as List;
    if (sessions.isEmpty) return 0;

    // Build a set of unique workout dates
    final workoutDates = <String>{};
    for (final s in sessions) {
      final dt = DateTime.parse(s['started_at'] as String);
      workoutDates.add(
        '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}',
      );
    }

    // Count consecutive days starting from today going backwards
    int streak = 0;
    var checkDate = DateTime.now();

    // If today has no workout, start from yesterday
    final todayStr =
        '${checkDate.year}-${checkDate.month.toString().padLeft(2, '0')}-${checkDate.day.toString().padLeft(2, '0')}';
    if (!workoutDates.contains(todayStr)) {
      checkDate = checkDate.subtract(const Duration(days: 1));
    }

    while (true) {
      final dateStr =
          '${checkDate.year}-${checkDate.month.toString().padLeft(2, '0')}-${checkDate.day.toString().padLeft(2, '0')}';
      if (workoutDates.contains(dateStr)) {
        streak++;
        checkDate = checkDate.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }

    return streak;
  }
}
