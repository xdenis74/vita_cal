import 'package:flutter/material.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import '../models/exercise_template.dart';

class WorkoutCategoryCard extends StatelessWidget {
  final WorkoutCategory category;
  final VoidCallback onTap;
  final bool isCustom;

  const WorkoutCategoryCard({
    super.key,
    required this.category,
    required this.onTap,
    this.isCustom = false,
  });

  String _getLocalizedName(AppLocalizations l10n) {
    return switch (category.id) {
      'chest' => l10n.workoutChest,
      'back' => l10n.workoutBack,
      'legs' => l10n.workoutLegs,
      'shoulders' => l10n.workoutShoulders,
      'arms' => l10n.workoutArms,
      'fullBody' => l10n.workoutFullBody,
      'cardio' => l10n.workoutCardio,
      'custom' => l10n.workoutCustom,
      _ => category.name,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (isCustom) {
      return _buildCustomCard(l10n);
    }

    final localizedName = _getLocalizedName(l10n);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 140,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF111318),
          borderRadius: BorderRadius.circular(20),
          border: Border(
            top: BorderSide(
              color: Color(category.accentColor),
              width: 3,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              category.icon,
              size: 32,
              color: Color(category.accentColor),
            ),
            const Spacer(),
            Text(
              localizedName.toUpperCase(),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              l10n.workoutExerciseCount(category.exerciseCount),
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF888888),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomCard(AppLocalizations l10n) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          color: const Color(0xFF111318),
          borderRadius: BorderRadius.circular(20),
        ),
        child: CustomPaint(
          painter: _DashedBorderPainter(
            color: const Color(0xFF464B65),
            borderRadius: 20,
            strokeWidth: 1.5,
            dashLength: 6,
            gapLength: 4,
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF1E2128),
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: Color(0xFF464B65),
                    size: 24,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.workoutCreateYour,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double borderRadius;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;

  _DashedBorderPainter({
    required this.color,
    required this.borderRadius,
    required this.strokeWidth,
    required this.dashLength,
    required this.gapLength,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );

    final path = Path()..addRRect(rrect);
    final metrics = path.computeMetrics();

    for (final metric in metrics) {
      double distance = 0;
      while (distance < metric.length) {
        final end = (distance + dashLength).clamp(0.0, metric.length);
        final extractPath = metric.extractPath(distance, end);
        canvas.drawPath(extractPath, paint);
        distance += dashLength + gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) =>
      color != oldDelegate.color ||
      strokeWidth != oldDelegate.strokeWidth ||
      dashLength != oldDelegate.dashLength ||
      gapLength != oldDelegate.gapLength;
}
