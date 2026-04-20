import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationSettings {
  final bool mealReminders;
  final bool waterReminders;
  final bool dailySummary;
  final TimeOfDay breakfastTime;
  final TimeOfDay lunchTime;
  final TimeOfDay dinnerTime;
  final TimeOfDay snackTime;

  const NotificationSettings({
    this.mealReminders = false,
    this.waterReminders = false,
    this.dailySummary = false,
    this.breakfastTime = const TimeOfDay(hour: 8, minute: 0),
    this.lunchTime = const TimeOfDay(hour: 12, minute: 30),
    this.dinnerTime = const TimeOfDay(hour: 19, minute: 0),
    this.snackTime = const TimeOfDay(hour: 16, minute: 0),
  });

  NotificationSettings copyWith({
    bool? mealReminders,
    bool? waterReminders,
    bool? dailySummary,
    TimeOfDay? breakfastTime,
    TimeOfDay? lunchTime,
    TimeOfDay? dinnerTime,
    TimeOfDay? snackTime,
  }) {
    return NotificationSettings(
      mealReminders: mealReminders ?? this.mealReminders,
      waterReminders: waterReminders ?? this.waterReminders,
      dailySummary: dailySummary ?? this.dailySummary,
      breakfastTime: breakfastTime ?? this.breakfastTime,
      lunchTime: lunchTime ?? this.lunchTime,
      dinnerTime: dinnerTime ?? this.dinnerTime,
      snackTime: snackTime ?? this.snackTime,
    );
  }
}

final notificationSettingsProvider =
    AsyncNotifierProvider<NotificationSettingsNotifier, NotificationSettings>(
      NotificationSettingsNotifier.new,
    );

class NotificationSettingsNotifier extends AsyncNotifier<NotificationSettings> {
  @override
  Future<NotificationSettings> build() async {
    final prefs = await SharedPreferences.getInstance();
    return NotificationSettings(
      mealReminders: prefs.getBool('notif_meal') ?? false,
      waterReminders: prefs.getBool('notif_water') ?? false,
      dailySummary: prefs.getBool('notif_summary') ?? false,
      breakfastTime: TimeOfDay(
        hour: prefs.getInt('notif_breakfast_h') ?? 8,
        minute: prefs.getInt('notif_breakfast_m') ?? 0,
      ),
      lunchTime: TimeOfDay(
        hour: prefs.getInt('notif_lunch_h') ?? 12,
        minute: prefs.getInt('notif_lunch_m') ?? 30,
      ),
      dinnerTime: TimeOfDay(
        hour: prefs.getInt('notif_dinner_h') ?? 19,
        minute: prefs.getInt('notif_dinner_m') ?? 0,
      ),
      snackTime: TimeOfDay(
        hour: prefs.getInt('notif_snack_h') ?? 16,
        minute: prefs.getInt('notif_snack_m') ?? 0,
      ),
    );
  }

  Future<void> saveSettings(NotificationSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notif_meal', settings.mealReminders);
    await prefs.setBool('notif_water', settings.waterReminders);
    await prefs.setBool('notif_summary', settings.dailySummary);
    await prefs.setInt('notif_breakfast_h', settings.breakfastTime.hour);
    await prefs.setInt('notif_breakfast_m', settings.breakfastTime.minute);
    await prefs.setInt('notif_lunch_h', settings.lunchTime.hour);
    await prefs.setInt('notif_lunch_m', settings.lunchTime.minute);
    await prefs.setInt('notif_dinner_h', settings.dinnerTime.hour);
    await prefs.setInt('notif_dinner_m', settings.dinnerTime.minute);
    await prefs.setInt('notif_snack_h', settings.snackTime.hour);
    await prefs.setInt('notif_snack_m', settings.snackTime.minute);
    state = AsyncValue.data(settings);
  }
}
