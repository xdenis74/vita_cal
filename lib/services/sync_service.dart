import 'dart:async';
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'local_database_service.dart';

class SyncService {
  static StreamSubscription? _connectivitySub;
  static bool _isSyncing = false;

  static void init() {
    // Listen for connectivity changes
    _connectivitySub = Connectivity().onConnectivityChanged.listen((results) {
      final hasConnection = results.any((r) => r != ConnectivityResult.none);
      if (hasConnection) {
        syncPendingItems();
      }
    });
  }

  static void dispose() {
    _connectivitySub?.cancel();
  }

  static Future<bool> get isOnline async {
    final results = await Connectivity().checkConnectivity();
    return results.any((r) => r != ConnectivityResult.none);
  }

  static Future<void> syncPendingItems() async {
    if (_isSyncing) return;
    _isSyncing = true;

    try {
      final items = await LocalDatabaseService.getPendingSyncItems();
      if (items.isEmpty) return;

      final supabase = Supabase.instance.client;
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) return;

      for (final item in items) {
        try {
          final table = item['table_name'] as String;
          final action = item['action'] as String;
          final payload = item['payload'] as String;

          Map<String, dynamic> data;
          try {
            data = jsonDecode(payload) as Map<String, dynamic>;
          } catch (_) {
            // Old format, skip
            await LocalDatabaseService.removeSyncItem((item['id'] as num).toInt());
            continue;
          }

          data['user_id'] = userId;

          switch (action) {
            case 'insert':
              await supabase.from(table).insert(data);
              break;
            case 'upsert':
              await supabase.from(table).upsert(data);
              break;
            case 'update':
              final recordId = item['record_id'] as String;
              await supabase.from(table).update(data).eq('id', recordId);
              break;
            case 'delete':
              final recordId = item['record_id'] as String;
              await supabase.from(table).delete().eq('id', recordId);
              break;
          }

          await LocalDatabaseService.removeSyncItem((item['id'] as num).toInt());
        } catch (e) {
          if (kDebugMode) debugPrint('Sync error for item ${item['id']}: $e');
          await LocalDatabaseService.incrementRetry((item['id'] as num).toInt());
        }
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Sync service error: $e');
    } finally {
      _isSyncing = false;
    }
  }
}
