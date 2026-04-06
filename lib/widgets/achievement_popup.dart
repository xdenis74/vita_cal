import 'package:flutter/material.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class AchievementPopup extends StatefulWidget {
  final String achievementKey;
  final VoidCallback onDismiss;

  const AchievementPopup({
    super.key,
    required this.achievementKey,
    required this.onDismiss,
  });

  @override
  State<AchievementPopup> createState() => _AchievementPopupState();
}

class _AchievementPopupState extends State<AchievementPopup>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );
    _controller.forward();
    Haptics.success();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  static IconData _iconForKey(String key) {
    switch (key) {
      case 'first_meal':
        return Icons.eco;
      case 'streak_7':
        return Icons.local_fire_department;
      case 'streak_30':
        return Icons.fitness_center;
      case 'meals_100':
        return Icons.psychology;
      case 'first_recipe':
        return Icons.restaurant_menu;
      case 'first_follow':
        return Icons.people;
      case 'wellness_complete':
        return Icons.favorite;
      case 'weight_goal':
        return Icons.track_changes;
      default:
        return Icons.emoji_events;
    }
  }

  static String _labelForKey(String key, AppLocalizations l10n) {
    switch (key) {
      case 'first_meal':
        return l10n.achievementFirstMeal;
      case 'streak_7':
        return l10n.achievementStreak7;
      case 'streak_30':
        return l10n.achievementStreak30;
      case 'meals_100':
        return l10n.achievementMeals100;
      case 'first_recipe':
        return l10n.achievementFirstRecipe;
      case 'first_follow':
        return l10n.achievementFirstFollow;
      case 'wellness_complete':
        return l10n.achievementWellnessComplete;
      case 'weight_goal':
        return l10n.achievementWeightGoal;
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final icon = _iconForKey(widget.achievementKey);
    final label = _labelForKey(widget.achievementKey, l10n);

    return FadeTransition(
      opacity: _fadeAnimation,
      child: Material(
        color: Colors.black54,
        child: Center(
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              width: 300,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withValues(alpha: 0.3),
                    blurRadius: 30,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Glow icon
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppColors.accentGradient,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accent.withValues(alpha: 0.4),
                          blurRadius: 20,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: Icon(icon, size: 40, color: Colors.white),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    l10n.achievementUnlockedTitle,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.accent,
                    ),
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: () {
                        Haptics.light();
                        widget.onDismiss();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.accent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'OK',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
