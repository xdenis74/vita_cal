import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/services/notification_service.dart';

/// Custom "soft-ask" screen shown before the system notification permission popup.
/// If user taps "Activează", we call the real system dialog.
/// If user taps "Nu acum", we skip straight to the next screen.
class NotificationPermissionScreen extends StatefulWidget {
  /// Called after the user makes a choice (so the caller decides where to navigate).
  final VoidCallback? onDone;

  const NotificationPermissionScreen({super.key, this.onDone});

  @override
  State<NotificationPermissionScreen> createState() =>
      _NotificationPermissionScreenState();
}

class _NotificationPermissionScreenState
    extends State<NotificationPermissionScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceCtrl;
  late final AnimationController _bellCtrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  late final Animation<double> _bellRotate;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fade = CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _entranceCtrl, curve: Curves.easeOutCubic));

    _bellCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: false);

    _bellRotate = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 0.08), weight: 15),
      TweenSequenceItem(tween: Tween(begin: 0.08, end: -0.08), weight: 30),
      TweenSequenceItem(tween: Tween(begin: -0.08, end: 0.05), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.05, end: -0.05), weight: 15),
      TweenSequenceItem(tween: Tween(begin: -0.05, end: 0.0), weight: 10),
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 10),
    ]).animate(_bellCtrl);

    _entranceCtrl.forward();
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    _bellCtrl.dispose();
    super.dispose();
  }

  Future<void> _activate() async {
    Haptics.medium();
    setState(() => _isLoading = true);
    // Mark permission as granted BEFORE requesting — so scheduleSmartNotifications works
    await NotificationService.markPermissionGranted();
    // Show the Apple system dialog
    await NotificationService.requestPermissions();
    // Schedule notifications now that we have permission
    await NotificationService.scheduleSmartNotifications(
      enabled: true,
      isRo: _isRo,
    );
    if (!mounted) return;
    setState(() => _isLoading = false);
    _done();
  }

  void _skip() {
    Haptics.light();
    _done();
  }

  void _done() {
    if (widget.onDone != null) {
      widget.onDone!();
    } else {
      context.go('/home');
    }
  }

  bool get _isRo =>
      Localizations.localeOf(context).languageCode == 'ro';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isRo = _isRo;

    final previews = [
      (
        CupertinoIcons.flame_fill,
        const Color(0xFFFF6B35),
        isRo ? 'Nu uita de prânz!' : 'Don\'t forget lunch!',
        isRo ? 'E momentul perfect să loghezi masa.' : 'Perfect time to log your meal.',
        '12:30',
      ),
      (
        CupertinoIcons.star_fill,
        const Color(0xFF6C63FF),
        isRo ? 'Streak-ul tău contează!' : 'Your streak matters!',
        isRo ? '5 zile consecutive — ești pe drumul cel bun.' : '5 days in a row — keep going!',
        '20:00',
      ),
      (
        CupertinoIcons.drop_fill,
        const Color(0xFF3B9EE8),
        isRo ? 'Ai băut suficientă apă?' : 'Had enough water?',
        isRo ? 'Hidratarea îți susține metabolismul.' : 'Hydration supports your metabolism.',
        '15:00',
      ),
    ];

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fade,
          child: SlideTransition(
            position: _slide,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                children: [
                  const SizedBox(height: 48),

                  // ── Animated bell ──
                  AnimatedBuilder(
                    animation: _bellCtrl,
                    builder: (context, _) {
                      return Transform.rotate(
                        angle: _bellRotate.value,
                        child: Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                AppColors.accent.withValues(alpha: 0.15),
                                AppColors.accent.withValues(alpha: 0.06),
                              ],
                            ),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.accent.withValues(alpha: 0.2),
                              width: 1.5,
                            ),
                          ),
                          child: const Icon(
                            CupertinoIcons.bell_fill,
                            size: 44,
                            color: AppColors.accent,
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 28),

                  // ── Title ──
                  Text(
                    isRo ? 'Rămâi motivat(ă)' : 'Stay motivated',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.instrumentSerif(
                      fontSize: 36,
                      color: theme.colorScheme.onSurface,
                      letterSpacing: -0.6,
                      height: 1.05,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    isRo
                        ? 'Trimite-ți remindere prietenoase pentru a-ți atinge obiectivul zilnic.'
                        : 'Get friendly reminders to hit your daily goal.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: theme.textTheme.bodySmall?.color,
                      letterSpacing: -0.2,
                      height: 1.45,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // ── Notification preview cards ──
                  ...previews.map(
                    (p) => _NotificationPreview(
                      icon: p.$1,
                      iconColor: p.$2,
                      title: p.$3,
                      subtitle: p.$4,
                      time: p.$5,
                      isDark: isDark,
                    ),
                  ),

                  const Spacer(),

                  // ── Activate button ──
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: AppColors.accentGradient,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.accent.withValues(alpha: 0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _activate,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          minimumSize: const Size(double.infinity, 56),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: Colors.white,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    CupertinoIcons.bell_fill,
                                    size: 18,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    isRo
                                        ? 'Activează notificările'
                                        : 'Enable notifications',
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      letterSpacing: -0.3,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // ── Skip button ──
                  TextButton(
                    onPressed: _skip,
                    style: TextButton.styleFrom(
                      minimumSize: const Size(double.infinity, 44),
                    ),
                    child: Text(
                      isRo ? 'Nu acum' : 'Not now',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: theme.textTheme.bodySmall?.color,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Notification preview card ──────────────────────

class _NotificationPreview extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String time;
  final bool isDark;

  const _NotificationPreview({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF1C1C1E)
            : const Color(0xFFF2F2F7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.black.withValues(alpha: 0.05),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // App icon placeholder
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Icon(
                icon,
                size: 20,
                color: iconColor,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onSurface,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 11,
                        color: theme.textTheme.bodySmall?.color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: theme.textTheme.bodySmall?.color,
                    letterSpacing: -0.1,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
