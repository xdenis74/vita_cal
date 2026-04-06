import 'package:flutter/material.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class MacroSummary extends StatelessWidget {
  final double proteinConsumed;
  final double carbsConsumed;
  final double fatConsumed;
  final int proteinTarget;
  final int carbsTarget;
  final int fatTarget;

  const MacroSummary({
    super.key,
    required this.proteinConsumed,
    required this.carbsConsumed,
    required this.fatConsumed,
    required this.proteinTarget,
    required this.carbsTarget,
    required this.fatTarget,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _MacroBar(
              label: AppLocalizations.of(context).macroProtein,
              consumed: proteinConsumed,
              target: proteinTarget,
              color: AppColors.protein,
              icon: Icons.fitness_center,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _MacroBar(
              label: AppLocalizations.of(context).macroCarbs,
              consumed: carbsConsumed,
              target: carbsTarget,
              color: AppColors.carbs,
              icon: Icons.bolt,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _MacroBar(
              label: AppLocalizations.of(context).macroFat,
              consumed: fatConsumed,
              target: fatTarget,
              color: AppColors.fat,
              icon: Icons.opacity,
            ),
          ),
        ],
      ),
    );
  }
}

class _MacroBar extends StatelessWidget {
  final String label;
  final double consumed;
  final int target;
  final Color color;
  final IconData icon;

  const _MacroBar({
    required this.label,
    required this.consumed,
    required this.target,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final progress = target > 0 ? (consumed / target).clamp(0.0, 1.0) : 0.0;

    return Column(
      children: [
        // Uppercase micro label
        Text(
          label.toUpperCase(),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isDark ? AppColors.darkTextTertiary : AppColors.lightTextTertiary,
            letterSpacing: 0.8,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        // Animated number
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: consumed),
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) {
            return Text(
              '${value.round()}',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: color,
                letterSpacing: -0.3,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
              textAlign: TextAlign.center,
            );
          },
        ),
        // Unit label
        Text(
          '/ ${target}g',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: isDark ? AppColors.darkTextTertiary : AppColors.lightTextTertiary,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 10),
        // Animated progress bar
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: progress),
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) {
            return Stack(
              children: [
                // Background track
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                // Fill
                FractionallySizedBox(
                  widthFactor: value,
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          color.withValues(alpha: 0.8),
                          color,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: [
                        BoxShadow(
                          color: color.withValues(alpha: 0.3),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
