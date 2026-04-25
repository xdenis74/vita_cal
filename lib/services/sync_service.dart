import 'dart:async';
import 'dart:convert';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'local_database_service.dart';

class SyncService {
  static StreamSubscription? _connectivitySub;
  static bool _isSyncing = false;
  static bool _initialized = false;
  static int _retryDelaySeconds = 1;
  static const int _maxRetryDelay = 30;

  static void init() {
    // Prevent double-init
    if (_initialized) return;
    _initialized = true;

    // Listen for connectivity changes — wrapped to survive iOS 26 simulator crash
    try {
      final connectivity = Connectivity();
      _connectivitySub = connectivity.onConnectivityChanged.listen(
        (results) {
          try {
            final hasConnection = results.any(
              (r) => r != ConnectivityResult.none,
            );
            if (hasConnection) {
              _syncWithBackoff();
            }
          } catch (e) {
            if (kDebugMode) debugPrint('Sync listener callback error: $e');
          }
        },
        onError: (e) {
          if (kDebugMode) debugPrint('Sync service connectivity error: $e');
        },
        cancelOnError: false,
      );
    } catch (e) {
      // Connectivity plugin can crash on iOS 26 simulator — app works without sync
      if (kDebugMode) debugPrint('Sync service init error (non-fatal): $e');
    }
  }

  /// Retry sync with exponential backoff (1s, 2s, 4s, ... max 30s).
  static Future<void> _syncWithBackoff() async {
    final success = await syncPendingItems();
    if (success) {
      _retryDelaySeconds = 1; // reset on success
    } else {
      final delay = _retryDelaySeconds;
      _retryDelaySeconds = (_retryDelaySeconds * 2).clamp(1, _maxRetryDelay);
      await Future.delayed(Duration(seconds: delay));
      // Don't auto-retry here; next connectivity event will pick it up.
    }
  }

  static void dispose() {
    _connectivitySub?.cancel();
    _connectivitySub = null;
    _initialized = false;
    _retryDelaySeconds = 1;
  }

  static Future<bool> get isOnline async {
    try {
      final results = await Connectivity().checkConnectivity();
      return results.any((r) => r != ConnectivityResult.none);
    } catch (e) {
      // Can crash on iOS simulator; treat as offline
      if (kDebugMode) debugPrint('Connectivity check error: $e');
      return false;
    }
  }

  /// Returns true if sync completed with no errors, false otherwise.
  static Future<bool> syncPendingItems() async {
    if (_isSyncing) return true;
    _isSyncing = true;

    bool hadErrors = false;

    try {
      final items = await LocalDatabaseService.getPendingSyncItems();
      if (items.isEmpty) return true;

      final supabase = Supabase.instance.client;
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) return false;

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
            await LocalDatabaseService.removeSyncItem(
              (item['id'] as num).toInt(),
            );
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

          await LocalDatabaseService.removeSyncItem(
            (item['id'] as num).toInt(),
          );
        } catch (e) {
          hadErrors = true;
          if (kDebugMode) debugPrint('Sync error for item ${item['id']}: $e');
          await LocalDatabaseService.incrementRetry(
            (item['id'] as num).toInt(),
          );
        }
      }
    } catch (e) {
      hadErrors = true;
      if (kDebugMode) debugPrint('Sync service error: $e');
    } finally {
      _isSyncing = false;
    }

    return !hadErrors;
  }
}
