import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/providers/notification_settings_provider.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/services/notification_service.dart';

class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final settingsAsync = ref.watch(notificationSettingsProvider);
    final profile = ref.watch(profileProvider).valueOrNull;
    final mealsPerDay = profile?.mealsPerDay ?? 3;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.notifSettingsTitle,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
          ),
        ),
      ),
      body: settingsAsync.when(
        loading: () => const Center(child: CupertinoActivityIndicator()),
        error: (_, __) => Center(child: Text(l10n.commonError)),
        data: (settings) => ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
          children: [
            // ── Meal Reminders ──
            _SectionCard(
              isDark: isDark,
              children: [
                _ToggleTile(
                  icon: CupertinoIcons.bell_fill,
                  label: l10n.notifMealReminders,
                  subtitle: l10n.notifMealRemindersDesc,
                  value: settings.mealReminders,
                  onChanged: (v) => _updateAndSchedule(
                    ref,
                    settings.copyWith(mealReminders: v),
                    mealsPerDay,
                    l10n,
                  ),
                ),
                if (settings.mealReminders) ...[
                  _Divider(isDark: isDark),
                  _TimeTile(
                    label: l10n.notifBreakfastTime,
                    time: settings.breakfastTime,
                    isDark: isDark,
                    onChanged: (t) => _updateAndSchedule(
                      ref,
                      settings.copyWith(breakfastTime: t),
                      mealsPerDay,
                      l10n,
                    ),
                  ),
                  _TimeTile(
                    label: l10n.notifLunchTime,
                    time: settings.lunchTime,
                    isDark: isDark,
                    onChanged: (t) => _updateAndSchedule(
                      ref,
                      settings.copyWith(lunchTime: t),
                      mealsPerDay,
                      l10n,
                    ),
                  ),
                  _TimeTile(
                    label: l10n.notifDinnerTime,
                    time: settings.dinnerTime,
                    isDark: isDark,
                    onChanged: (t) => _updateAndSchedule(
                      ref,
                      settings.copyWith(dinnerTime: t),
                      mealsPerDay,
                      l10n,
                    ),
                  ),
                  if (mealsPerDay >= 4)
                    _TimeTile(
                      label: l10n.notifSnackTime,
                      time: settings.snackTime,
                      isDark: isDark,
                      onChanged: (t) => _updateAndSchedule(
                        ref,
                        settings.copyWith(snackTime: t),
                        mealsPerDay,
                        l10n,
                      ),
                    ),
                ],
              ],
            ),

            const SizedBox(height: 16),

            // ── Water Reminders ──
            _SectionCard(
              isDark: isDark,
              children: [
                _ToggleTile(
                  icon: CupertinoIcons.drop_fill,
                  label: l10n.notifWaterReminders,
                  subtitle: l10n.notifWaterRemindersDesc,
                  value: settings.waterReminders,
                  onChanged: (v) => _updateAndSchedule(
                    ref,
                    settings.copyWith(waterReminders: v),
                    mealsPerDay,
                    l10n,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ── Daily Summary ──
            _SectionCard(
              isDark: isDark,
              children: [
                _ToggleTile(
                  icon: CupertinoIcons.chart_bar_fill,
                  label: l10n.notifDailySummary,
                  subtitle: l10n.notifDailySummaryDesc,
                  value: settings.dailySummary,
                  onChanged: (v) => _updateAndSchedule(
                    ref,
                    settings.copyWith(dailySummary: v),
                    mealsPerDay,
                    l10n,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateAndSchedule(
    WidgetRef ref,
    NotificationSettings settings,
    int mealsPerDay,
    AppLocalizations l10n,
  ) async {
    Haptics.selection();
    await ref.read(notificationSettingsProvider.notifier).saveSettings(settings);

    await NotificationService.scheduleMealReminders(
      enabled: settings.mealReminders,
      breakfastHour: settings.breakfastTime.hour,
      breakfastMinute: settings.breakfastTime.minute,
      lunchHour: settings.lunchTime.hour,
      lunchMinute: settings.lunchTime.minute,
      dinnerHour: settings.dinnerTime.hour,
      dinnerMinute: settings.dinnerTime.minute,
      snackHour: settings.snackTime.hour,
      snackMinute: settings.snackTime.minute,
      mealsPerDay: mealsPerDay,
      title: l10n.notifMealReminderTitle,
      body: l10n.notifMealReminderBody,
    );

    await NotificationService.scheduleWaterReminders(
      enabled: settings.waterReminders,
      title: l10n.notifWaterReminderTitle,
      body: l10n.notifWaterReminderBody,
    );

    await NotificationService.scheduleDailySummary(
      enabled: settings.dailySummary,
      title: l10n.notifDailySummaryTitle,
      body: l10n.notifDailySummaryBody,
    );
  }
}

// ── Reusable widgets ──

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
                    color: Theme.of(context).brightness == Brightness.dark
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            const SizedBox(width: 34),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  letterSpacing: -0.2,
                ),
              ),
            ),
            Text(
              formatted,
              style: TextStyle(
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
    var selected = Duration(hours: time.hour, minutes: time.minute);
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
                  child: Text(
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
