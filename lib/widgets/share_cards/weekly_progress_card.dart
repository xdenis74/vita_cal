import 'package:flutter/material.dart';
import 'package:vita_cal/core/theme/app_colors.dart';

class WeeklyProgressCard extends StatelessWidget {
  final int longevityScore;
  final int streakDays;
  final int totalXP;
  final int totalScans;
  final String? recentBadge;
  final GlobalKey repaintKey;

  const WeeklyProgressCard({
    super.key,
    required this.longevityScore,
    required this.streakDays,
    required this.totalXP,
    required this.totalScans,
    this.recentBadge,
    required this.repaintKey,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final weekNumber = ((now.difference(DateTime(now.year, 1, 1)).inDays) / 7)
        .ceil();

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
              'SĂPTĂMÂNA $weekNumber · ${now.year}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white.withValues(alpha: 0.5),
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 24),
            const Icon(Icons.biotech, size: 40, color: AppColors.accentLight),
            const SizedBox(height: 8),
            Text(
              '$longevityScore/100',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Longevity Score',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withValues(alpha: 0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Scor Longevitate: $longevityScore/100',
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.accentLight,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _StatChip(
                  iconData: Icons.local_fire_department,
                  value: '$streakDays zile',
                ),
                const SizedBox(width: 16),
                _StatChip(iconData: Icons.star, value: '$totalXP XP'),
                const SizedBox(width: 16),
                _StatChip(
                  iconData: Icons.camera_alt,
                  value: '$totalScans scan\u0103ri',
                ),
              ],
            ),
            if (recentBadge != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  recentBadge!,
                  style: const TextStyle(fontSize: 14, color: Colors.white),
                ),
              ),
            ],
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
}

class _StatChip extends StatelessWidget {
  final IconData iconData;
  final String value;
  const _StatChip({required this.iconData, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(iconData, size: 14, color: Colors.white.withValues(alpha: 0.8)),
        const SizedBox(width: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            color: Colors.white.withValues(alpha: 0.8),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
