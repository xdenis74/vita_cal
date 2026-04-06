import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:vita_cal/models/meal.dart';
import 'package:vita_cal/widgets/health_score_badge.dart';
import 'package:vita_cal/widgets/longevity_food_badge.dart';
import 'package:vita_cal/core/utils/food_classifier.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/core/utils/l10n_helpers.dart';

class MealCard extends StatefulWidget {
  final Meal meal;

  const MealCard({
    super.key,
    required this.meal,
  });

  @override
  State<MealCard> createState() => _MealCardState();
}

class _MealCardState extends State<MealCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      reverseDuration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  IconData _mealTypeIcon(String type) {
    switch (type) {
      case 'Mic dejun':
        return CupertinoIcons.sun_max_fill;
      case 'Pr\u00e2nz':
        return CupertinoIcons.cloud_sun_fill;
      case 'Cin\u0103':
        return CupertinoIcons.moon_fill;
      default:
        return CupertinoIcons.leaf_arrow_circlepath;
    }
  }

  Meal get meal => widget.meal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final timeFormat = DateFormat('HH:mm');

    final classification = meal.items.isNotEmpty
        ? FoodClassifier.classifyMeal(meal.items.map((i) => i.name).toList())
        : FoodClassifier.classify(meal.mealType);

    return GestureDetector(
      onTapDown: (_) => _scaleController.forward(),
      onTapUp: (_) => _scaleController.reverse(),
      onTapCancel: () => _scaleController.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) => Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        ),
        child: Stack(
          children: [
            Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 56,
                height: 56,
                child: meal.photoUrl != null && meal.photoUrl!.isNotEmpty
                    ? Image.network(
                        meal.photoUrl!,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            color: AppColors.accent.withValues(alpha: 0.1),
                            child: const Center(
                              child: SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.accent,
                                ),
                              ),
                            ),
                          );
                        },
                        errorBuilder: (_, _, _) => _buildPlaceholder(),
                      )
                    : _buildPlaceholder(),
              ),
            ),

            const SizedBox(width: 14),

            // Meal info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context).mealTypeName(meal.mealType),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.3,
                      color: theme.colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          '${meal.totalCalories} kcal',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.accent,
                            letterSpacing: -0.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '  \u2022  ${timeFormat.format(meal.loggedAt)}',
                        style: TextStyle(
                          fontSize: 13,
                          color: theme.textTheme.bodySmall?.color,
                          letterSpacing: -0.1,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Mini macro badges
                  Row(
                    children: [
                      _MiniMacroBadge(
                        label: 'P',
                        value: '${meal.totalProtein.round()}g',
                        color: AppColors.protein,
                      ),
                      const SizedBox(width: 6),
                      _MiniMacroBadge(
                        label: 'C',
                        value: '${meal.totalCarbs.round()}g',
                        color: AppColors.carbs,
                      ),
                      const SizedBox(width: 6),
                      _MiniMacroBadge(
                        label: 'G',
                        value: '${meal.totalFat.round()}g',
                        color: AppColors.fat,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Health score badge
            HealthScoreBadge(
              score: meal.healthScore,
              size: 40,
            ),
          ],
        ),
      ),
    ),
            Positioned(
              top: 6,
              right: 8,
              child: LongevityFoodBadge(classification: classification),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: AppColors.accent.withValues(alpha: 0.08),
      child: Icon(
        _mealTypeIcon(meal.mealType),
        color: AppColors.accent,
        size: 24,
      ),
    );
  }
}

class _MiniMacroBadge extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MiniMacroBadge({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '$label $value',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: color,
          letterSpacing: 0,
        ),
      ),
    );
  }
}
