import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/daily_health_log.dart';

class DailyHealthRepository {
  final SupabaseClient _client;
  DailyHealthRepository(this._client);

  Future<void> upsertDailyLog(DailyHealthLog log) async {
    await _client.from('daily_health_logs').upsert(
      log.toJson(),
      onConflict: 'user_id,log_date',
    );
  }

  Future<List<DailyHealthLog>> getLogsForRange(
    String userId,
    DateTime start,
    DateTime end,
  ) async {
    final startStr = start.toIso8601String().substring(0, 10);
    final endStr = end.toIso8601String().substring(0, 10);
    final data = await _client
        .from('daily_health_logs')
        .select()
        .eq('user_id', userId)
        .gte('log_date', startStr)
        .lte('log_date', endStr)
        .order('log_date', ascending: false);
    return (data as List).map((j) => DailyHealthLog.fromJson(j)).toList();
  }

  Future<List<DailyHealthLog>> getLatestLogs(String userId, int days) async {
    final now = DateTime.now();
    final start = now.subtract(Duration(days: days - 1));
    return getLogsForRange(userId, start, now);
  }
}
