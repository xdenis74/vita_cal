import 'package:supabase_flutter/supabase_flutter.dart';

class WaterLog {
  final String userId;
  final int glasses;
  final int target;
  final DateTime logDate;

  const WaterLog({
    required this.userId,
    required this.glasses,
    required this.target,
    required this.logDate,
  });

  factory WaterLog.fromJson(Map<String, dynamic> json) {
    return WaterLog(
      userId: json['user_id'] as String,
      glasses: (json['glasses'] as num?)?.toInt() ?? 0,
      target: (json['target'] as num?)?.toInt() ?? 8,
      logDate: DateTime.parse(json['log_date'] as String),
    );
  }
}

class WaterRepository {
  final SupabaseClient _client;
  WaterRepository(this._client);

  Future<WaterLog?> getWaterLog(String userId, DateTime date) async {
    final dateStr = date.toIso8601String().substring(0, 10);
    final data = await _client
        .from('water_logs')
        .select()
        .eq('user_id', userId)
        .eq('log_date', dateStr)
        .maybeSingle();
    if (data == null) return null;
    return WaterLog.fromJson(data);
  }

  Future<void> upsertWaterLog({
    required String userId,
    required int glasses,
    required int target,
    required DateTime date,
  }) async {
    final dateStr = date.toIso8601String().substring(0, 10);
    await _client.from('water_logs').upsert(
      {
        'user_id': userId,
        'glasses': glasses,
        'target': target,
        'log_date': dateStr,
      },
      onConflict: 'user_id,log_date',
    );
  }

  Future<List<WaterLog>> getWaterLogsForRange(
    String userId,
    DateTime start,
    DateTime end,
  ) async {
    final startStr = start.toIso8601String().substring(0, 10);
    final endStr = end.toIso8601String().substring(0, 10);
    final data = await _client
        .from('water_logs')
        .select()
        .eq('user_id', userId)
        .gte('log_date', startStr)
        .lte('log_date', endStr)
        .order('log_date');
    return (data as List).map((j) => WaterLog.fromJson(j)).toList();
  }
}
