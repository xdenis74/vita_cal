import 'package:flutter/material.dart';
import 'package:vita_cal/core/theme/app_colors.dart';

class StreakMilestoneCard extends StatelessWidget {
  final int streakDays;
  final int totalXP;
  final String milestoneEmoji;
  final String milestoneTitle;
  final GlobalKey repaintKey;

  const StreakMilestoneCard({
    super.key,
    required this.streakDays,
    required this.totalXP,
    required this.milestoneEmoji,
    required this.milestoneTitle,
    required this.repaintKey,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      key: repaintKey,
      child: Container(
        width: 360,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2e3448), Color(0xFF464B65)],
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'STREAK MILESTONE',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white.withValues(alpha: 0.5),
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 24),
            Text(milestoneEmoji, style: const TextStyle(fontSize: 56)),
            const SizedBox(height: 16),
            Text(
              '$streakDays ZILE',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              milestoneTitle,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white.withValues(alpha: 0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.star,
                    size: 16,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$totalXP XP acumulat',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.8),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _getMotivationalQuote(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.accentLight,
                fontWeight: FontWeight.w500,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 24,
                    height: 24,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Calora AI',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white.withValues(alpha: 0.5),
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.3,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _getMotivationalQuote() {
    if (streakDays >= 100) return '"Disciplina e libertate."';
    if (streakDays >= 30) return '"Obiceiurile bune devin a doua natură."';
    if (streakDays >= 14) return '"Consistența bate perfecțiunea."';
    if (streakDays >= 7) return '"O săptămână de progres real!"';
    return '"Fiecare zi contează."';
  }
}
