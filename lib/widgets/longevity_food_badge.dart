import 'package:flutter/material.dart';
import 'package:vita_cal/core/utils/food_classifier.dart';

class LongevityFoodBadge extends StatelessWidget {
  final FoodClassification classification;
  final VoidCallback? onTap;

  const LongevityFoodBadge({
    super.key,
    required this.classification,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => _showDetail(context),
      child: Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: classification.backgroundColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: classification.color,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              classification.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: classification.color,
                letterSpacing: -0.2,
              ),
            ),
            if (classification.longevityPoints != 0) ...[
              const SizedBox(width: 4),
              Text(
                classification.longevityPoints > 0
                    ? '+${classification.longevityPoints.toStringAsFixed(1)}'
                    : classification.longevityPoints.toStringAsFixed(1),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: classification.color.withValues(alpha: 0.7),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1C1C1E) : Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: classification.color,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  classification.label,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: classification.color,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              classification.explanation,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                height: 1.5,
                color: isDark
                    ? Colors.white.withValues(alpha: 0.9)
                    : Colors.black.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
