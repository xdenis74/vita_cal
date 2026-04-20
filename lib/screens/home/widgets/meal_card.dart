import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:vita_cal/models/meal.dart';
import 'package:vita_cal/widgets/health_score_badge.dart';
import 'package:vita_cal/widgets/longevity_food_badge.dart';
import 'package:vita_cal/core/utils/food_classifier.dart';
import 'package:vita_cal/core/theme/pastel_palette.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/core/utils/l10n_helpers.dart';

class MealCard extends StatefulWidget {
  final Meal meal;

  const MealCard({super.key, required this.meal});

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
    final p = PastelPalette.of(context);
    final timeFormat = DateFormat('HH:mm');

    final classification = meal.items.isNotEmpty
        ? FoodClassifier.classifyMeal(meal.items.map((i) => i.name).toList())
        : FoodClassifier.classify(meal.mealType);

    // Pick pastel tone based on meal type
    final tone = _toneForMealType(meal.mealType, p);

    return GestureDetector(
      onTapDown: (_) => _scaleController.forward(),
      onTapUp: (_) => _scaleController.reverse(),
      onTapCancel: () => _scaleController.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) =>
            Transform.scale(scale: _scaleAnimation.value, child: child),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: p.card,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: p.line2),
                boxShadow: p.isDark
                    ? null
                    : [
                        BoxShadow(
                          color: const Color(
                            0xFF1B1A17,
                          ).withValues(alpha: 0.03),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                        BoxShadow(
                          color: const Color(
                            0xFF1B1A17,
                          ).withValues(alpha: 0.04),
                          blurRadius: 14,
                          offset: const Offset(0, 4),
                        ),
                      ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    // Thumbnail
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child:
                            meal.photoUrl != null && meal.photoUrl!.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: meal.photoUrl!,
                                fit: BoxFit.cover,
                                memCacheHeight: 120,
                                memCacheWidth: 120,
                                fadeInDuration: const Duration(
                                  milliseconds: 150,
                                ),
                                placeholder: (_, _) =>
                                    Container(color: tone.base),
                                errorWidget: (_, _, _) =>
                                    _buildPlaceholder(tone),
                              )
                            : _buildPlaceholder(tone),
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Meal info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Flexible(
                                child: Text(
                                  AppLocalizations.of(
                                    context,
                                  ).mealTypeName(meal.mealType),
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.3,
                                    color: p.ink1,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                timeFormat.format(meal.loggedAt),
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 10,
                                  color: p.ink3,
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
                                color: p.lilac.deep,
                              ),
                              const SizedBox(width: 6),
                              _MiniMacroBadge(
                                label: 'C',
                                value: '${meal.totalCarbs.round()}g',
                                color: p.peach.deep,
                              ),
                              const SizedBox(width: 6),
                              _MiniMacroBadge(
                                label: 'G',
                                value: '${meal.totalFat.round()}g',
                                color: p.mint.deep,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Right side: serif kcal + small kcal label
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${meal.totalCalories}',
                          style: GoogleFonts.instrumentSerif(
                            fontSize: 22,
                            color: p.ink1,
                            height: 1.0,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'kcal',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 9,
                            color: p.ink3,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 8),
                    HealthScoreBadge(score: meal.healthScore, size: 36),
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

  Widget _buildPlaceholder(PastelTone tone) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [tone.base, tone.base.withValues(alpha: 0.7)],
        ),
      ),
      child: Icon(_mealTypeIcon(meal.mealType), color: tone.deep, size: 22),
    );
  }

  PastelTone _toneForMealType(String type, PastelPalette p) {
    switch (type) {
      case 'Mic dejun':
        return p.peach;
      case 'Prânz':
        return p.mint;
      case 'Cină':
        return p.lilac;
      default:
        return p.sand;
    }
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
