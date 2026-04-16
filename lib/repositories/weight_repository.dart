import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/weight_log.dart';

class WeightRepository {
  final SupabaseClient _client;

  WeightRepository(this._client);

  Future<List<WeightLog>> getWeightLogs(String userId, {int limit = 30}) async {
    final data = await _client
        .from('weight_logs')
        .select()
        .eq('user_id', userId)
        .order('logged_at', ascending: false)
        .limit(limit);

    return (data as List)
        .map((json) => WeightLog.fromJson(json as Map<String, dynamic>))
        .toList()
        .reversed
        .toList();
  }

  Future<WeightLog> addWeightLog(String userId, double weight) async {
    final result = await _client
        .from('weight_logs')
        .insert({'user_id': userId, 'weight': weight})
        .select()
        .maybeSingle();
    if (result == null) throw Exception('Failed to add weight log');
    return WeightLog.fromJson(result);
  }

  Future<void> deleteWeightLog(String id) async {
    await _client.from('weight_logs').delete().eq('id', id);
  }
}
