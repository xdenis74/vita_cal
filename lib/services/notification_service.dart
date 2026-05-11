import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static bool _tzInitialized = false;

  static Future<void> initialize() async {
    if (!_tzInitialized) {
      tz.initializeTimeZones();
      _tzInitialized = true;
    }

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    // All false — we ask explicitly via NotificationPermissionScreen.
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _plugin.initialize(settings);
  }

  static Future<void> requestPermissions() async {
    // iOS
    await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    // Android 13+ (API 33) — POST_NOTIFICATIONS is a runtime permission
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  // ── Permission flag ──

  static const _permKey = 'notifications_permission_granted';

  static Future<bool> hasPermission() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_permKey) ?? false;
  }

  static Future<void> markPermissionGranted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_permKey, true);
  }

  // ── Schedule smart daily notifications ──
  // 4 notifications per day at optimal times

  static Future<void> scheduleSmartNotifications({
    required bool enabled,
    required bool isRo,
  }) async {
    // Never schedule without explicit user permission — avoids iOS auto-popup.
    final granted = await hasPermission();
    if (!granted) return;

    await _plugin.cancelAll();
    if (!enabled) return;

    final notifications = <_ScheduledNotif>[
      // 08:30 — Morning motivation
      _ScheduledNotif(
        id: 100,
        hour: 8,
        minute: 30,
        title: isRo ? 'Bună dimineața!' : 'Good morning!',
        body: isRo
            ? 'Începe ziua cu un mic dejun sănătos. Loghează ce mănânci!'
            : 'Start the day with a healthy breakfast. Log what you eat!',
      ),
      // 12:30 — Lunch reminder
      _ScheduledNotif(
        id: 101,
        hour: 12,
        minute: 30,
        title: isRo ? 'Pauza de prânz' : 'Lunch break',
        body: isRo
            ? 'Nu uita să loghezi prânzul. Fiecare masă contează!'
            : 'Don\'t forget to log lunch. Every meal counts!',
      ),
      // 15:00 — Hydration + movement
      _ScheduledNotif(
        id: 102,
        hour: 15,
        minute: 0,
        title: isRo ? 'Hidratează-te!' : 'Stay hydrated!',
        body: isRo
            ? 'Ai băut suficientă apă azi? O scurtă mișcare te reenergizează.'
            : 'Had enough water today? A quick stretch re-energizes you.',
      ),
      // 20:00 — Evening recap
      _ScheduledNotif(
        id: 103,
        hour: 20,
        minute: 0,
        title: isRo ? 'Recap zilnic' : 'Daily recap',
        body: isRo
            ? 'Verifică progresul de azi. Ești pe drumul cel bun!'
            : 'Check today\'s progress. You\'re on the right track!',
      ),
    ];

    for (final n in notifications) {
      await _scheduleDailyAtTime(
        id: n.id,
        hour: n.hour,
        minute: n.minute,
        title: n.title,
        body: n.body,
      );
    }
  }

  // ── Schedule meal reminders ──

  static Future<void> scheduleMealReminders({
    required bool enabled,
    required int breakfastHour,
    required int breakfastMinute,
    required int lunchHour,
    required int lunchMinute,
    required int dinnerHour,
    required int dinnerMinute,
    required int snackHour,
    required int snackMinute,
    required int mealsPerDay,
    required String title,
    required String body,
  }) async {
    // Cancel existing meal reminders (IDs 110-115)
    for (var i = 110; i <= 115; i++) {
      await _plugin.cancel(i);
    }

    if (!enabled) return;

    final meals = <MapEntry<int, TimeOfDay>>[
      MapEntry(110, TimeOfDay(hour: breakfastHour, minute: breakfastMinute)),
      MapEntry(111, TimeOfDay(hour: lunchHour, minute: lunchMinute)),
      MapEntry(112, TimeOfDay(hour: dinnerHour, minute: dinnerMinute)),
    ];

    if (mealsPerDay >= 4) {
      meals.add(
          MapEntry(113, TimeOfDay(hour: snackHour, minute: snackMinute)));
    }

    for (final entry in meals) {
      await _scheduleDailyAtTime(
        id: entry.key,
        hour: entry.value.hour,
        minute: entry.value.minute,
        title: title,
        body: body,
      );
    }
  }

  // ── Schedule water reminders ──

  static Future<void> scheduleWaterReminders({
    required bool enabled,
    required String title,
    required String body,
  }) async {
    // Cancel existing water reminders (IDs 200-206)
    for (var i = 200; i <= 206; i++) {
      await _plugin.cancel(i);
    }

    if (!enabled) return;

    // Every 2 hours from 8:00 to 20:00
    final hours = [8, 10, 12, 14, 16, 18, 20];
    for (var i = 0; i < hours.length; i++) {
      await _scheduleDailyAtTime(
        id: 200 + i,
        hour: hours[i],
        minute: 0,
        title: title,
        body: body,
      );
    }
  }

  // ── Schedule daily summary ──

  static Future<void> scheduleDailySummary({
    required bool enabled,
    required String title,
    required String body,
  }) async {
    await _plugin.cancel(300);

    if (!enabled) return;

    await _scheduleDailyAtTime(
      id: 300,
      hour: 20,
      minute: 0,
      title: title,
      body: body,
    );
  }

  // ── Cancel all ──

  static Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  // ── Private: schedule at exact daily time ──

  static Future<void> _scheduleDailyAtTime({
    required int id,
    required int hour,
    required int minute,
    required String title,
    required String body,
  }) async {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);

    // If the time already passed today, schedule for tomorrow
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    await _plugin.zonedSchedule(
      id,
      title,
      body,
      scheduled,
      const NotificationDetails(
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
        android: AndroidNotificationDetails(
          'calora_reminders',
          'Reminders',
          channelDescription: 'Meal and wellness reminders',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );

    // Store scheduled time for reference
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('notif_schedule_$id', '$hour:$minute');
  }
}

class _ScheduledNotif {
  final int id;
  final int hour;
  final int minute;
  final String title;
  final String body;

  const _ScheduledNotif({
    required this.id,
    required this.hour,
    required this.minute,
    required this.title,
    required this.body,
  });
}
