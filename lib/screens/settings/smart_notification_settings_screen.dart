import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/services/smart_notification_service.dart';

// ── Preference keys ──
const _kMealNotifs = 'smart_notif_meals';
const _kStreakNotifs = 'smart_notif_streak';
const _kReportNotifs = 'smart_notif_reports';
const _kAchievementNotifs = 'smart_notif_achievements';
const _kQuietStart = 'smart_notif_quiet_start';
const _kQuietEnd = 'smart_notif_quiet_end';

class SmartNotificationSettingsScreen extends StatefulWidget {
  const SmartNotificationSettingsScreen({super.key});

  @override
  State<SmartNotificationSettingsScreen> createState() =>
      _SmartNotificationSettingsScreenState();
}

class _SmartNotificationSettingsScreenState
    extends State<SmartNotificationSettingsScreen> {
  bool _mealNotifs = true;
  bool _streakNotifs = true;
  bool _reportNotifs = true;
  bool _achievementNotifs = true;
  TimeOfDay _quietStart = const TimeOfDay(hour: 22, minute: 0);
  TimeOfDay _quietEnd = const TimeOfDay(hour: 8, minute: 0);
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _mealNotifs = prefs.getBool(_kMealNotifs) ?? true;
      _streakNotifs = prefs.getBool(_kStreakNotifs) ?? true;
      _reportNotifs = prefs.getBool(_kReportNotifs) ?? true;
      _achievementNotifs = prefs.getBool(_kAchievementNotifs) ?? true;
      _quietStart = TimeOfDay(
        hour: prefs.getInt(_kQuietStart) ?? 22,
        minute: 0,
      );
      _quietEnd = TimeOfDay(
        hour: prefs.getInt(_kQuietEnd) ?? 8,
        minute: 0,
      );
      _loaded = true;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kMealNotifs, _mealNotifs);
    await prefs.setBool(_kStreakNotifs, _streakNotifs);
    await prefs.setBool(_kReportNotifs, _reportNotifs);
    await prefs.setBool(_kAchievementNotifs, _achievementNotifs);
    await prefs.setInt(_kQuietStart, _quietStart.hour);
    await prefs.setInt(_kQuietEnd, _quietEnd.hour);
  }

  void _updateBool(void Function() mutate) {
    Haptics.selection();
    setState(mutate);
    _saveSettings();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Notificari inteligente',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
          ),
        ),
      ),
      body: !_loaded
          ? const Center(child: CupertinoActivityIndicator())
          : ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              children: [
                // ── Header ──
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    'Calora Ai invata cand mananci si trimite '
                    'remindere la momentul potrivit.',
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      height: 1.4,
                    ),
                  ),
                ),

                // ── Notification types ──
                _SectionCard(
                  isDark: isDark,
                  children: [
                    _ToggleTile(
                      icon: CupertinoIcons.bell_fill,
                      label: 'Mese',
                      subtitle:
                          'Remindere pentru micul dejun, pranz si cina',
                      value: _mealNotifs,
                      onChanged: (v) =>
                          _updateBool(() => _mealNotifs = v),
                    ),
                    _Divider(isDark: isDark),
                    _ToggleTile(
                      icon: CupertinoIcons.flame_fill,
                      label: 'Streak',
                      subtitle:
                          'Alerte cand streak-ul tau e in pericol',
                      value: _streakNotifs,
                      onChanged: (v) =>
                          _updateBool(() => _streakNotifs = v),
                    ),
                    _Divider(isDark: isDark),
                    _ToggleTile(
                      icon: CupertinoIcons.chart_bar_fill,
                      label: 'Rapoarte',
                      subtitle:
                          'Sumar saptamanal cu progresul tau',
                      value: _reportNotifs,
                      onChanged: (v) =>
                          _updateBool(() => _reportNotifs = v),
                    ),
                    _Divider(isDark: isDark),
                    _ToggleTile(
                      icon: CupertinoIcons.star_fill,
                      label: 'Achievements',
                      subtitle: 'Notificari cand atingi un obiectiv',
                      value: _achievementNotifs,
                      onChanged: (v) =>
                          _updateBool(() => _achievementNotifs = v),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ── Quiet hours ──
                Padding(
                  padding: const EdgeInsets.only(left: 4, bottom: 8),
                  child: Text(
                    'Ore linistite',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
                _SectionCard(
                  isDark: isDark,
                  children: [
                    _TimeTile(
                      label: 'De la',
                      time: _quietStart,
                      isDark: isDark,
                      onChanged: (t) {
                        Haptics.selection();
                        setState(() => _quietStart = t);
                        _saveSettings();
                      },
                    ),
                    _Divider(isDark: isDark),
                    _TimeTile(
                      label: 'Pana la',
                      time: _quietEnd,
                      isDark: isDark,
                      onChanged: (t) {
                        Haptics.selection();
                        setState(() => _quietEnd = t);
                        _saveSettings();
                      },
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.only(left: 4, top: 8),
                  child: Text(
                    'Nu vei primi notificari in acest interval.',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // ── Test button ──
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: CupertinoButton(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(14),
                    onPressed: _sendTestNotification,
                    child: const Text(
                      'Testeaza notificare',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Future<void> _sendTestNotification() async {
    Haptics.medium();
    final service = SmartNotificationService();
    final plugin = FlutterLocalNotificationsPlugin();
    await service.showTestNotification(notificationsPlugin: plugin);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Notificare trimisa!'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

// ── Reusable widgets (match existing notification_settings_screen style) ──

class _SectionCard extends StatelessWidget {
  final bool isDark;
  final List<Widget> children;

  const _SectionCard({required this.isDark, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(children: children),
    );
  }
}

class _ToggleTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleTile({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.3,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color:
                        Theme.of(context).brightness == Brightness.dark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          CupertinoSwitch(
            value: value,
            activeTrackColor: AppColors.accent,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _TimeTile extends StatelessWidget {
  final String label;
  final TimeOfDay time;
  final bool isDark;
  final ValueChanged<TimeOfDay> onChanged;

  const _TimeTile({
    required this.label,
    required this.time,
    required this.isDark,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final formatted =
        '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

    return InkWell(
      onTap: () => _showTimePicker(context),
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(
              CupertinoIcons.moon_fill,
              size: 22,
              color: AppColors.accent,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.3,
                ),
              ),
            ),
            Text(
              formatted,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTimePicker(BuildContext context) {
    var selected =
        Duration(hours: time.hour, minutes: time.minute);
    showCupertinoModalPopup(
      context: context,
      builder: (ctx) => Container(
        height: 260,
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.darkCard
            : Colors.white,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CupertinoButton(
                  child: const Text(
                    'OK',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onPressed: () {
                    final h = selected.inHours;
                    final m = selected.inMinutes % 60;
                    onChanged(TimeOfDay(hour: h, minute: m));
                    Navigator.of(ctx).pop();
                  },
                ),
              ],
            ),
            Expanded(
              child: CupertinoTimerPicker(
                mode: CupertinoTimerPickerMode.hm,
                initialTimerDuration: selected,
                onTimerDurationChanged: (d) => selected = d,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  final bool isDark;
  const _Divider({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      indent: 50,
      color: isDark
          ? Colors.white.withValues(alpha: 0.06)
          : Colors.black.withValues(alpha: 0.06),
    );
  }
}
