import 'package:flutter/material.dart';
import 'package:vita_cal/core/theme/app_colors.dart';

class WorkoutColors {
  final bool isDark;

  const WorkoutColors._(this.isDark);

  factory WorkoutColors.of(BuildContext context) {
    return WorkoutColors._(Theme.of(context).brightness == Brightness.dark);
  }

  Color get background =>
      isDark ? const Color(0xFF0D0F13) : AppColors.lightBackground;
  Color get card =>
      isDark ? const Color(0xFF111318) : AppColors.lightCard;
  Color get surface =>
      isDark ? const Color(0xFF1E2128) : AppColors.lightSurface;
  Color get field =>
      isDark ? const Color(0xFF1A1D24) : AppColors.lightSurface;
  Color get divider =>
      isDark ? const Color(0xFF1A1D24) : AppColors.lightDivider;
  Color get border =>
      isDark ? const Color(0xFF1E2128) : AppColors.lightDivider;
  Color get primaryText =>
      isDark ? Colors.white : AppColors.lightText;
  Color get secondaryText =>
      isDark ? const Color(0xFFCCCCCC) : AppColors.lightTextSecondary;
  Color get tertiaryText =>
      isDark ? const Color(0xFF888888) : AppColors.lightTextSecondary;
  Color get quaternaryText =>
      isDark ? const Color(0xFF666666) : AppColors.lightTextTertiary;
  Color get disabledText =>
      isDark ? const Color(0xFF555555) : AppColors.lightTextDisabled;
  Color get borderInactive =>
      isDark ? const Color(0xFF333333) : AppColors.lightDivider;
}
