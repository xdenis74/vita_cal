import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_spacing.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => _buildTheme(Brightness.light);
  static ThemeData get dark => _buildTheme(Brightness.dark);

  // ── SF Pro via system font (iOS) with Roboto fallback (Android) ──
  static const String _fontFamily = '.SF Pro Text';
  static const String _displayFamily = '.SF Pro Display';
  static const List<String> _fallback = ['Roboto', 'sans-serif'];

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final bg = isDark ? AppColors.darkBackground : AppColors.lightBackground;
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final card = isDark ? AppColors.darkCard : AppColors.lightCard;
    final text = isDark ? AppColors.darkText : AppColors.lightText;
    final textSecondary =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final textTertiary =
        isDark ? AppColors.darkTextTertiary : AppColors.lightTextTertiary;
    final divider = isDark ? AppColors.darkDivider : AppColors.lightDivider;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.coral,
      onSecondary: Colors.white,
      tertiary: AppColors.teal,
      onTertiary: Colors.white,
      surface: surface,
      onSurface: text,
      error: AppColors.error,
      onError: Colors.white,
    );

    return ThemeData(
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: bg,
      canvasColor: bg,
      cardColor: card,
      dividerColor: divider,
      textTheme: _textTheme(text, textSecondary, textTertiary),
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: _fontFamily,
          fontFamilyFallback: _fallback,
          fontSize: 17,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.4,
          color: text,
        ),
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusCard),
        ),
        margin: EdgeInsets.zero,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          minimumSize: const Size(44, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          ),
          textStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontFamilyFallback: _fallback,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          minimumSize: const Size(44, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          ),
          textStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontFamilyFallback: _fallback,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 8,
        highlightElevation: 12,
        shape: const CircleBorder(),
        sizeConstraints: BoxConstraints.tight(const Size(56, 56)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusInput),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        hintStyle: TextStyle(
          fontFamily: _fontFamily,
          fontFamilyFallback: _fallback,
          color: textTertiary,
          fontSize: 17,
          letterSpacing: -0.43,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: bg.withValues(alpha: 0.8),
        selectedItemColor: AppColors.primary,
        unselectedItemColor: isDark
            ? AppColors.darkIconSecondary
            : AppColors.lightIconSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: const TextStyle(
          fontFamily: _fontFamily,
          fontFamilyFallback: _fallback,
          fontSize: 10,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: _fontFamily,
          fontFamilyFallback: _fallback,
          fontSize: 10,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.12,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: AppColors.primary.withValues(alpha: 0.15),
        labelStyle: TextStyle(
          fontFamily: _fontFamily,
          fontFamilyFallback: _fallback,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: -0.2,
          color: text,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusChip),
        ),
        side: BorderSide(color: divider),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusSheet),
          ),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return Colors.white;
          return isDark ? Colors.white : const Color(0xFFE9E9EB);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.primary;
          return isDark ? const Color(0xFF39393D) : const Color(0xFFE9E9EB);
        }),
      ),
    );
  }

  static TextTheme _textTheme(
      Color text, Color secondary, Color tertiary) {
    return TextTheme(
      // ── Display: Hero numbers (calorie count, main score) ──
      displayLarge: TextStyle(
        fontFamily: _displayFamily,
        fontFamilyFallback: _fallback,
        fontSize: 48,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.0,
        height: 1.1,
        color: text,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      // ── Display secondary (ring center, HR, secondary metrics) ──
      displayMedium: TextStyle(
        fontFamily: _displayFamily,
        fontFamilyFallback: _fallback,
        fontSize: 36,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.5,
        height: 1.15,
        color: text,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      // ── Display small (macro numbers) ──
      displaySmall: TextStyle(
        fontFamily: _displayFamily,
        fontFamilyFallback: _fallback,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        height: 1.2,
        color: text,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),

      // ── H1: Screen title ──
      headlineLarge: TextStyle(
        fontFamily: _displayFamily,
        fontFamilyFallback: _fallback,
        fontSize: 34,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        height: 1.2,
        color: text,
      ),
      // ── H2: Section title ──
      headlineMedium: TextStyle(
        fontFamily: _displayFamily,
        fontFamilyFallback: _fallback,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.35,
        height: 1.27,
        color: text,
      ),
      // ── H3: Card title / subsection ──
      headlineSmall: TextStyle(
        fontFamily: _displayFamily,
        fontFamilyFallback: _fallback,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.38,
        height: 1.25,
        color: text,
      ),

      // ── Title Large: Button text ──
      titleLarge: TextStyle(
        fontFamily: _fontFamily,
        fontFamilyFallback: _fallback,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: text,
      ),
      // ── Title Medium ──
      titleMedium: TextStyle(
        fontFamily: _fontFamily,
        fontFamilyFallback: _fallback,
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: text,
      ),
      // ── Title Small ──
      titleSmall: TextStyle(
        fontFamily: _fontFamily,
        fontFamilyFallback: _fallback,
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.15,
        color: text,
      ),

      // ── Body: Primary content ──
      bodyLarge: TextStyle(
        fontFamily: _fontFamily,
        fontFamilyFallback: _fallback,
        fontSize: 17,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.43,
        height: 1.29,
        color: text,
      ),
      // ── Body: Secondary text ──
      bodyMedium: TextStyle(
        fontFamily: _fontFamily,
        fontFamilyFallback: _fallback,
        fontSize: 15,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.24,
        height: 1.33,
        color: text,
      ),
      // ── Label / Caption ──
      bodySmall: TextStyle(
        fontFamily: _fontFamily,
        fontFamilyFallback: _fallback,
        fontSize: 13,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.08,
        height: 1.38,
        color: tertiary,
      ),

      // ── Labels ──
      labelLarge: TextStyle(
        fontFamily: _fontFamily,
        fontFamilyFallback: _fallback,
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: text,
      ),
      // ── Micro label (PROTEIN, CARBS, FAT) ──
      labelMedium: TextStyle(
        fontFamily: _fontFamily,
        fontFamilyFallback: _fallback,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.8,
        height: 1.33,
        color: secondary,
      ),
      // ── Tab bar label ──
      labelSmall: TextStyle(
        fontFamily: _fontFamily,
        fontFamilyFallback: _fallback,
        fontSize: 10,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.12,
        color: secondary,
      ),
    );
  }
}
