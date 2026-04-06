import 'package:flutter/material.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class WaterTracker extends StatefulWidget {
  final int glasses;
  final int target;
  final ValueChanged<int> onChanged;

  const WaterTracker({
    super.key,
    required this.glasses,
    this.target = 8,
    required this.onChanged,
  });

  @override
  State<WaterTracker> createState() => _WaterTrackerState();
}

class _WaterTrackerState extends State<WaterTracker>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;
  bool _prevGoalReached = false;

  bool get _goalReached => widget.glasses >= widget.target;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeOut),
    );
    _prevGoalReached = _goalReached;
  }

  @override
  void didUpdateWidget(WaterTracker oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nowReached = widget.glasses >= widget.target;
    if (nowReached && !_prevGoalReached) {
      Haptics.success();
      _glowController.forward(from: 0);
    }
    _prevGoalReached = nowReached;
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final hasWater = widget.glasses > 0;

    return AnimatedBuilder(
      animation: _glowAnimation,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            gradient: hasWater
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? [AppColors.darkCard, AppColors.water.withValues(alpha: 0.06)]
                        : [AppColors.lightCard, AppColors.water.withValues(alpha: 0.05)],
                  )
                : null,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              if (!isDark)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              if (_glowAnimation.value > 0)
                BoxShadow(
                  color: AppColors.water.withValues(alpha: 0.25 * _glowAnimation.value),
                  blurRadius: 20 * _glowAnimation.value,
                  spreadRadius: 2 * _glowAnimation.value,
                ),
            ],
          ),
          child: child,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.water_drop, size: 20, color: AppColors.water),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context).waterTitle,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.4,
                  color: theme.colorScheme.onSurface,
                ),
              ),
              const Spacer(),
              if (_goalReached)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Icon(
                    Icons.check_circle,
                    size: 18,
                    color: AppColors.success,
                  ),
                ),
              Text(
                AppLocalizations.of(context).waterGlasses(widget.glasses, widget.target),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: _goalReached ? AppColors.success : AppColors.water,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Water glass indicators
          Row(
            children: List.generate(widget.target.clamp(1, 20), (index) {
              final isFilled = index < widget.glasses;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    Haptics.light();
                    if (index < widget.glasses) {
                      widget.onChanged(index);
                    } else {
                      widget.onChanged(index + 1);
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: index < widget.target - 1 ? 6 : 0,
                    ),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(
                        begin: 0,
                        end: isFilled ? 1.0 : 0.0,
                      ),
                      duration: Duration(
                        milliseconds: 400 + (index * 50),
                      ),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) {
                        return Container(
                          height: 32,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Color.lerp(
                              AppColors.water.withValues(alpha: 0.1),
                              AppColors.water,
                              value,
                            ),
                            boxShadow: value > 0.5
                                ? [
                                    BoxShadow(
                                      color: AppColors.water.withValues(alpha: 0.3 * value),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ]
                                : null,
                          ),
                          child: value > 0.5
                              ? Center(
                                  child: Icon(
                                    Icons.water_drop,
                                    size: 14,
                                    color:
                                        Colors.white.withValues(alpha: value),
                                  ),
                                )
                              : null,
                        );
                      },
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
