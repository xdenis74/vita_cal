import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> initialize() async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _plugin.initialize(settings);
  }

  static Future<void> requestPermissions() async {
    await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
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
    // Cancel existing meal reminders (IDs 100-105)
    for (var i = 100; i <= 105; i++) {
      await _plugin.cancel(i);
    }

    if (!enabled) return;

    final meals = <MapEntry<int, TimeOfDay>>[
      MapEntry(100, TimeOfDay(hour: breakfastHour, minute: breakfastMinute)),
      MapEntry(101, TimeOfDay(hour: lunchHour, minute: lunchMinute)),
      MapEntry(102, TimeOfDay(hour: dinnerHour, minute: dinnerMinute)),
    ];

    if (mealsPerDay >= 4) {
      meals.add(
          MapEntry(103, TimeOfDay(hour: snackHour, minute: snackMinute)));
    }

    for (final entry in meals) {
      await _scheduleDailyNotification(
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
      await _scheduleDailyNotification(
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

    await _scheduleDailyNotification(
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

  // ── Private helper ──

  static Future<void> _scheduleDailyNotification({
    required int id,
    required int hour,
    required int minute,
    required String title,
    required String body,
  }) async {
    await _plugin.periodicallyShowWithDuration(
      id,
      title,
      body,
      const Duration(hours: 24),
      const NotificationDetails(
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
        android: AndroidNotificationDetails(
          'calora_reminders',
          'Reminders',
          channelDescription: 'Meal and water reminders',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );

    // Store scheduled time for reference
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('notif_schedule_$id', '$hour:$minute');
  }
}
