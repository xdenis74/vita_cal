import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class OptimalTimes {
  final int breakfastHour;
  final int breakfastMinute;
  final int lunchHour;
  final int lunchMinute;
  final int dinnerHour;
  final int dinnerMinute;
  final int streakWarningHour;
  final int streakWarningMinute;

  const OptimalTimes({
    this.breakfastHour = 8,
    this.breakfastMinute = 0,
    this.lunchHour = 12,
    this.lunchMinute = 30,
    this.dinnerHour = 19,
    this.dinnerMinute = 30,
    this.streakWarningHour = 20,
    this.streakWarningMinute = 30,
  });

  Map<String, dynamic> toJson() => {
        'bh': breakfastHour,
        'bm': breakfastMinute,
        'lh': lunchHour,
        'lm': lunchMinute,
        'dh': dinnerHour,
        'dm': dinnerMinute,
        'sh': streakWarningHour,
        'sm': streakWarningMinute,
      };

  factory OptimalTimes.fromJson(Map<String, dynamic> json) => OptimalTimes(
        breakfastHour: (json['bh'] as num?)?.toInt() ?? 8,
        breakfastMinute: (json['bm'] as num?)?.toInt() ?? 0,
        lunchHour: (json['lh'] as num?)?.toInt() ?? 12,
        lunchMinute: (json['lm'] as num?)?.toInt() ?? 30,
        dinnerHour: (json['dh'] as num?)?.toInt() ?? 19,
        dinnerMinute: (json['dm'] as num?)?.toInt() ?? 30,
        streakWarningHour: (json['sh'] as num?)?.toInt() ?? 20,
        streakWarningMinute: (json['sm'] as num?)?.toInt() ?? 30,
      );
}

class SmartNotificationService {
  static const _appOpensKey = 'sn_app_opens';
  static const _mealLogTimesKey = 'sn_meal_log_times';
  static const _optimalTimesKey = 'sn_optimal_times';
  static const _notifOpenCountKey = 'sn_notif_open_count';
  static const _notifIgnoreCountKey = 'sn_notif_ignore_count';
  static const _weeklyNotifCountKey = 'sn_weekly_notif_count';
  static const _weeklyNotifResetKey = 'sn_weekly_notif_reset';

  /// Record an app open event
  Future<void> recordAppOpen() async {
    final prefs = await SharedPreferences.getInstance();
    final opens = prefs.getStringList(_appOpensKey) ?? [];
    opens.add(DateTime.now().toIso8601String());
    // Keep last 50
    if (opens.length > 50) opens.removeRange(0, opens.length - 50);
    await prefs.setStringList(_appOpensKey, opens);
  }

  /// Record a meal log event
  Future<void> recordMealLog() async {
    final prefs = await SharedPreferences.getInstance();
    final logs = prefs.getStringList(_mealLogTimesKey) ?? [];
    logs.add(DateTime.now().toIso8601String());
    if (logs.length > 30) logs.removeRange(0, logs.length - 30);
    await prefs.setStringList(_mealLogTimesKey, logs);
  }

  /// Calculate optimal send times from usage patterns
  Future<OptimalTimes> calculateOptimalTimes() async {
    final prefs = await SharedPreferences.getInstance();
    final openStrings = prefs.getStringList(_appOpensKey) ?? [];
    final logStrings = prefs.getStringList(_mealLogTimesKey) ?? [];

    // Need at least 7 days of data
    if (openStrings.length < 7) return const OptimalTimes(); // fallback defaults

    final logs = logStrings.map((s) => DateTime.parse(s)).toList();

    // Calculate typical meal times from log history
    int breakfastHour = 8, lunchHour = 12, dinnerHour = 19;

    final morningLogs =
        logs.where((d) => d.hour >= 5 && d.hour <= 11).toList();
    final noonLogs =
        logs.where((d) => d.hour >= 11 && d.hour <= 15).toList();
    final eveningLogs =
        logs.where((d) => d.hour >= 17 && d.hour <= 22).toList();

    if (morningLogs.length >= 3) {
      breakfastHour = (morningLogs.map((d) => d.hour).reduce((a, b) => a + b) /
              morningLogs.length)
          .round();
    }
    if (noonLogs.length >= 3) {
      lunchHour = (noonLogs.map((d) => d.hour).reduce((a, b) => a + b) /
              noonLogs.length)
          .round();
    }
    if (eveningLogs.length >= 3) {
      dinnerHour = (eveningLogs.map((d) => d.hour).reduce((a, b) => a + b) /
              eveningLogs.length)
          .round();
    }

    // Send reminder 30 min before typical meal time
    final optimal = OptimalTimes(
      breakfastHour: (breakfastHour - 1).clamp(6, 10),
      breakfastMinute: 30,
      lunchHour: lunchHour.clamp(11, 14),
      lunchMinute: 0,
      dinnerHour: (dinnerHour - 1).clamp(17, 20),
      dinnerMinute: 30,
    );

    // Cache
    await prefs.setString(_optimalTimesKey, jsonEncode(optimal.toJson()));
    return optimal;
  }

  /// Get cached optimal times or calculate
  Future<OptimalTimes> getOptimalTimes() async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString(_optimalTimesKey);
    if (cached != null) {
      return OptimalTimes.fromJson(
          jsonDecode(cached) as Map<String, dynamic>);
    }
    return calculateOptimalTimes();
  }

  /// Check if we should reduce notification frequency
  Future<int> getMaxWeeklyNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final ignored = prefs.getInt(_notifIgnoreCountKey) ?? 0;
    if (ignored >= 5) return 1; // User ignores most notifications
    if (ignored >= 3) return 3;
    return 5; // Default max
  }

  /// Track notification sent
  Future<bool> canSendNotification() async {
    final prefs = await SharedPreferences.getInstance();

    // Check weekly reset
    final lastReset = prefs.getString(_weeklyNotifResetKey);
    final now = DateTime.now();
    if (lastReset != null) {
      final resetDate = DateTime.parse(lastReset);
      if (now.difference(resetDate).inDays >= 7) {
        await prefs.setInt(_weeklyNotifCountKey, 0);
        await prefs.setString(
            _weeklyNotifResetKey, now.toIso8601String());
      }
    } else {
      await prefs.setString(
          _weeklyNotifResetKey, now.toIso8601String());
    }

    final weeklyCount = prefs.getInt(_weeklyNotifCountKey) ?? 0;
    final maxWeekly = await getMaxWeeklyNotifications();

    if (weeklyCount >= maxWeekly) return false;

    return true;
  }

  Future<void> markNotificationSent() async {
    final prefs = await SharedPreferences.getInstance();
    final count = prefs.getInt(_weeklyNotifCountKey) ?? 0;
    await prefs.setInt(_weeklyNotifCountKey, count + 1);
  }

  Future<void> markNotificationIgnored() async {
    final prefs = await SharedPreferences.getInstance();
    final count = prefs.getInt(_notifIgnoreCountKey) ?? 0;
    await prefs.setInt(_notifIgnoreCountKey, count + 1);
  }

  Future<void> markNotificationOpened() async {
    final prefs = await SharedPreferences.getInstance();
    final count = prefs.getInt(_notifOpenCountKey) ?? 0;
    await prefs.setInt(_notifOpenCountKey, count + 1);
    // Reset ignore counter on engagement
    await prefs.setInt(_notifIgnoreCountKey, 0);
  }

  /// Schedule all daily notifications using flutter_local_notifications
  Future<void> scheduleSmartNotifications({
    required FlutterLocalNotificationsPlugin notificationsPlugin,
    required String userName,
    required int currentStreak,
    required bool hasLoggedBreakfast,
    required bool hasLoggedLunch,
    required bool hasLoggedDinner,
  }) async {
    final times = await getOptimalTimes();
    final canSend = await canSendNotification();
    if (!canSend) return;

    final now = DateTime.now();
    final hour = now.hour;

    // Cancel previous scheduled smart notifications (IDs 500-510)
    for (int i = 500; i <= 510; i++) {
      await notificationsPlugin.cancel(i);
    }

    const androidDetails = AndroidNotificationDetails(
      'smart_notifications',
      'Notificari inteligente',
      channelDescription: 'Notificari bazate pe obiceiurile tale',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );
    const darwinDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    const details = NotificationDetails(
      android: androidDetails,
      iOS: darwinDetails,
    );

    // Breakfast reminder — schedule as periodic if not yet logged
    if (!hasLoggedBreakfast && hour < times.breakfastHour) {
      await notificationsPlugin.periodicallyShowWithDuration(
        500,
        'Buna dimineata, $userName!',
        'Scanneaza micul dejun pentru a incepe ziua bine',
        const Duration(hours: 24),
        details,
      );
      await markNotificationSent();
    }

    // Lunch reminder
    if (!hasLoggedLunch && hour < times.lunchHour) {
      await notificationsPlugin.periodicallyShowWithDuration(
        501,
        'Timp de pranz!',
        'Scanneaza masa pentru tracking complet azi',
        const Duration(hours: 24),
        details,
      );
    }

    // Streak warning
    if (currentStreak > 0 && hour < times.streakWarningHour) {
      await notificationsPlugin.periodicallyShowWithDuration(
        502,
        'Streak de $currentStreak zile in pericol!',
        'Mai ai putin timp — logheaza o masa acum',
        const Duration(hours: 24),
        details,
      );
    }
  }

  /// Show an immediate test notification
  Future<void> showTestNotification({
    required FlutterLocalNotificationsPlugin notificationsPlugin,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'smart_notifications',
      'Notificari inteligente',
      channelDescription: 'Notificari bazate pe obiceiurile tale',
      importance: Importance.high,
      priority: Priority.high,
    );
    const darwinDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );
    const details = NotificationDetails(
      android: androidDetails,
      iOS: darwinDetails,
    );

    await notificationsPlugin.show(
      599,
      'Calora Ai',
      'Notificarile inteligente functioneaza!',
      details,
    );
  }
}
