import 'package:flutter/material.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import '../models/exercise_template.dart';

class WorkoutCategoryCard extends StatefulWidget {
  final WorkoutCategory category;
  final VoidCallback onTap;
  final bool isCustom;

  const WorkoutCategoryCard({
    super.key,
    required this.category,
    required this.onTap,
    this.isCustom = false,
  });

  @override
  State<WorkoutCategoryCard> createState() => _WorkoutCategoryCardState();
}

class _WorkoutCategoryCardState extends State<WorkoutCategoryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleController;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scale = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  // Visual config per category
  static const _categoryVisuals =
      <
        String,
        ({
          String roHint,
          String enHint,
          IconData bgIcon,
          List<int> darkGradient,
          List<int> lightGradient,
        })
      >{
        'chest': (
          roHint: 'Piept · Triceps',
          enHint: 'Chest · Triceps',
          bgIcon: Icons.expand,
          darkGradient: [0xFF1A1D2E, 0xFF14161F],
          lightGradient: [0xFFF0F1F8, 0xFFE8E9F2],
        ),
        'back': (
          roHint: 'Dorsal · Biceps',
          enHint: 'Lats · Biceps',
          bgIcon: Icons.swap_vert,
          darkGradient: [0xFF151D28, 0xFF111820],
          lightGradient: [0xFFECF2F8, 0xFFE4ECF4],
        ),
        'legs': (
          roHint: 'Cvadriceps · Fesieri',
          enHint: 'Quads · Glutes',
          bgIcon: Icons.airline_seat_legroom_extra,
          darkGradient: [0xFF1A1528, 0xFF141120],
          lightGradient: [0xFFF2EEF8, 0xFFEBE6F4],
        ),
        'shoulders': (
          roHint: 'Deltoizi · Trapez',
          enHint: 'Delts · Traps',
          bgIcon: Icons.fitness_center,
          darkGradient: [0xFF1D1A14, 0xFF18160F],
          lightGradient: [0xFFF6F3EE, 0xFFF0ECE5],
        ),
        'arms': (
          roHint: 'Biceps · Triceps',
          enHint: 'Biceps · Triceps',
          bgIcon: Icons.sports_mma,
          darkGradient: [0xFF1D1418, 0xFF181014],
          lightGradient: [0xFFF6EEF0, 0xFFF0E6EA],
        ),
        'fullBody': (
          roHint: 'Complet · Forță',
          enHint: 'Complete · Strength',
          bgIcon: Icons.bolt,
          darkGradient: [0xFF141D1A, 0xFF111815],
          lightGradient: [0xFFEDF6F3, 0xFFE5F0EC],
        ),
        'cardio': (
          roHint: 'Rezistență · Ardere',
          enHint: 'Endurance · Burn',
          bgIcon: Icons.monitor_heart_outlined,
          darkGradient: [0xFF1D1C14, 0xFF181710],
          lightGradient: [0xFFF6F5EE, 0xFFF0EFE6],
        ),
        'home': (
          roHint: 'Bodyweight · Rapid',
          enHint: 'Bodyweight · Quick',
          bgIcon: Icons.home_rounded,
          darkGradient: [0xFF142220, 0xFF111D1B],
          lightGradient: [0xFFEDF6F3, 0xFFE5F0EC],
        ),
      };

  String _getLocalizedName(AppLocalizations l10n) {
    return switch (widget.category.id) {
      'chest' => l10n.workoutChest,
      'back' => l10n.workoutBack,
      'legs' => l10n.workoutLegs,
      'shoulders' => l10n.workoutShoulders,
      'arms' => l10n.workoutArms,
      'fullBody' => l10n.workoutFullBody,
      'cardio' => l10n.workoutCardio,
      'home' => l10n.workoutHome,
      'custom' => l10n.workoutCustom,
      _ => widget.category.name,
    };
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isCustom) return _buildCustomCard(context);

    final l10n = AppLocalizations.of(context);
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final localizedName = _getLocalizedName(l10n);
    final accentColor = Color(widget.category.accentColor);
    final visuals = _categoryVisuals[widget.category.id];
    final hint = visuals != null
        ? (isRo ? visuals.roHint : visuals.enHint)
        : '';
    final bgIcon = visuals?.bgIcon ?? widget.category.icon;
    final gradColors = isDark
        ? (visuals?.darkGradient ?? [0xFF131620, 0xFF111318])
        : (visuals?.lightGradient ?? [0xFFF0F1F8, 0xFFE8E9F2]);

    return GestureDetector(
      onTapDown: (_) => _scaleController.forward(),
      onTapUp: (_) {
        _scaleController.reverse();
        widget.onTap();
      },
      onTapCancel: () => _scaleController.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (context, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(gradColors[0]), Color(gradColors[1])],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark
                  ? accentColor.withValues(alpha: 0.15)
                  : accentColor.withValues(alpha: 0.2),
              width: 1,
            ),
          ),
          child: Stack(
            children: [
              // Large decorative background icon
              Positioned(
                right: -12,
                bottom: -8,
                child: Icon(
                  bgIcon,
                  size: 90,
                  color: accentColor.withValues(alpha: isDark ? 0.06 : 0.08),
                ),
              ),
              // Top accent line
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        accentColor.withValues(alpha: isDark ? 0.6 : 0.5),
                        accentColor.withValues(alpha: 0.0),
                      ],
                    ),
                  ),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon badge
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: accentColor.withValues(
                          alpha: isDark ? 0.15 : 0.12,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        widget.category.icon,
                        size: 20,
                        color: accentColor,
                      ),
                    ),
                    const Spacer(),
                    // Name
                    Text(
                      localizedName,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.darkText
                            : AppColors.lightText,
                        height: 1.1,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Muscle hint
                    Text(
                      hint,
                      style: TextStyle(
                        fontSize: 11,
                        color: isDark
                            ? accentColor.withValues(alpha: 0.6)
                            : accentColor.withValues(alpha: 0.8),
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                    ),
                    const SizedBox(height: 8),
                    // Bottom row: exercise count + estimated time
                    Row(
                      children: [
                        _InfoPill(
                          icon: Icons.layers_rounded,
                          text: '${widget.category.exerciseCount}',
                        ),
                        const SizedBox(width: 6),
                        _InfoPill(
                          icon: Icons.schedule_rounded,
                          text: '~${_estimateMinutes(widget.category)}m',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  int _estimateMinutes(WorkoutCategory cat) {
    int totalSec = 0;
    for (final e in cat.exercises) {
      if (e.isCardio && e.durationMinutes != null) {
        totalSec += e.durationMinutes! * 60;
      } else {
        totalSec += e.defaultSets * (30 + e.restSeconds);
      }
    }
    return (totalSec / 60).ceil();
  }

  Widget _buildCustomCard(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTapDown: (_) => _scaleController.forward(),
      onTapUp: (_) {
        _scaleController.reverse();
        widget.onTap();
      },
      onTapCancel: () => _scaleController.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (context, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [const Color(0xFF161A24), const Color(0xFF111318)]
                  : [const Color(0xFFF0F1F8), const Color(0xFFE8E9F2)],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppColors.accent.withValues(alpha: 0.25),
              width: 1,
            ),
          ),
          child: Stack(
            children: [
              // Decorative plus pattern
              Positioned(
                right: -10,
                bottom: -10,
                child: Icon(
                  Icons.add_rounded,
                  size: 80,
                  color: AppColors.accent.withValues(
                    alpha: isDark ? 0.06 : 0.08,
                  ),
                ),
              ),
              // Top accent
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.accent.withValues(alpha: 0.4),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              // Content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.accent.withValues(alpha: 0.15),
                      ),
                      child: Icon(
                        Icons.add_rounded,
                        color: AppColors.accent,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      l10n.workoutBuildYours,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? AppColors.darkText
                            : AppColors.lightText,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.workoutPickExercises,
                      style: TextStyle(
                        fontSize: 11,
                        color: isDark
                            ? AppColors.darkTextTertiary
                            : AppColors.lightTextTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoPill({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.black.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 10,
            color: isDark
                ? AppColors.darkTextTertiary
                : AppColors.lightTextTertiary,
          ),
          const SizedBox(width: 3),
          Text(
            text,
            style: TextStyle(
              fontSize: 10,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
