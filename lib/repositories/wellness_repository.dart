import 'package:supabase_flutter/supabase_flutter.dart';

class WellnessRepository {
  final SupabaseClient _client;

  WellnessRepository(this._client);

  Future<Set<String>> getTodayCompletions(String userId) async {
    final today = DateTime.now();
    final dateStr =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    final data = await _client
        .from('wellness_completions')
        .select('exercise_id')
        .eq('user_id', userId)
        .eq('completed_date', dateStr);

    return (data as List)
        .map((e) => e['exercise_id'] as String)
        .toSet();
  }

  Future<void> completeExercise(String userId, String exerciseId) async {
    final today = DateTime.now();
    final dateStr =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    await _client.from('wellness_completions').upsert(
      {
        'user_id': userId,
        'exercise_id': exerciseId,
        'completed_date': dateStr,
      },
      onConflict: 'user_id,exercise_id,completed_date',
    );
  }

  Future<void> uncompleteExercise(String userId, String exerciseId) async {
    final today = DateTime.now();
    final dateStr =
        '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

    await _client
        .from('wellness_completions')
        .delete()
        .eq('user_id', userId)
        .eq('exercise_id', exerciseId)
        .eq('completed_date', dateStr);
  }

  Future<int> totalCompletions(String userId) async {
    final data = await _client
        .from('wellness_completions')
        .select('id')
        .eq('user_id', userId);
    return (data as List).length;
  }
}
