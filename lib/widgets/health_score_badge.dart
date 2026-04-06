import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../core/theme/app_colors.dart';

class HealthScoreBadge extends StatelessWidget {
  final int score;
  final double size;

  const HealthScoreBadge({
    super.key,
    required this.score,
    this.size = 40,
  });

  Color get _color {
    if (score >= 7) return AppColors.healthGreen;
    if (score >= 4) return AppColors.healthYellow;
    return AppColors.healthOrange;
  }

  IconData get _icon {
    if (score >= 7) return CupertinoIcons.leaf_arrow_circlepath;
    if (score >= 4) return CupertinoIcons.sun_max_fill;
    return CupertinoIcons.exclamationmark_triangle_fill;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            _color.withValues(alpha: 0.15),
            _color.withValues(alpha: 0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(size / 3),
        border: Border.all(
          color: _color.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Center(
        child: Icon(
          _icon,
          size: size * 0.45,
          color: _color,
        ),
      ),
    );
  }
}
