import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Soft pastel palette from Claude Design — theme-aware accessor.
///
/// Call `PastelPalette.of(context)` to get the right colors for the
/// current brightness. Each tone has a `base` (fill/card) and a `deep`
/// (text/icon/ring) variant that reads well on that fill.
class PastelPalette {
  final Brightness brightness;

  const PastelPalette._(this.brightness);

  factory PastelPalette.of(BuildContext context) =>
      PastelPalette._(Theme.of(context).brightness);

  bool get isDark => brightness == Brightness.dark;

  // ── Page & canvas ──
  Color get page => isDark ? AppColors.pageDark : AppColors.pageCream;
  Color get canvas => isDark ? AppColors.canvasDark : AppColors.canvasCream;
  Color get card => isDark ? AppColors.cardDark : Colors.white;
  Color get card2 => isDark ? AppColors.cardDark2 : const Color(0xFFFBF9F4);

  // ── Ink (text) ──
  Color get ink1 => isDark ? AppColors.inkInverse : AppColors.inkPrimary;
  Color get ink2 => isDark ? AppColors.inkDarkSecondary : AppColors.inkSecondary;
  Color get ink3 => isDark ? AppColors.inkDarkTertiary : AppColors.inkTertiary;

  // ── Lines ──
  Color get line => isDark
      ? Colors.white.withValues(alpha: 0.08)
      : const Color(0xFF1B1A17).withValues(alpha: 0.08);
  Color get line2 => isDark
      ? Colors.white.withValues(alpha: 0.04)
      : const Color(0xFF1B1A17).withValues(alpha: 0.04);

  // ── Pastel tones ──
  PastelTone get mint => PastelTone(
        base: isDark ? AppColors.aMintDark : AppColors.aMint,
        deep: isDark ? AppColors.aMintDeepDark : AppColors.aMintDeep,
      );
  PastelTone get peach => PastelTone(
        base: isDark ? AppColors.aPeachDark : AppColors.aPeach,
        deep: isDark ? AppColors.aPeachDeepDark : AppColors.aPeachDeep,
      );
  PastelTone get lilac => PastelTone(
        base: isDark ? AppColors.aLilacDark : AppColors.aLilac,
        deep: isDark ? AppColors.aLilacDeepDark : AppColors.aLilacDeep,
      );
  PastelTone get sand => PastelTone(
        base: isDark ? AppColors.aSandDark : AppColors.aSand,
        deep: isDark ? AppColors.aSandDeepDark : AppColors.aSandDeep,
      );
  PastelTone get sky => PastelTone(
        base: isDark ? AppColors.aSkyDark : AppColors.aSky,
        deep: isDark ? AppColors.aSkyDeepDark : AppColors.aSkyDeep,
      );
  PastelTone get blush => PastelTone(
        base: isDark ? AppColors.aBlushDark : AppColors.aBlush,
        deep: isDark ? AppColors.aBlushDeepDark : AppColors.aBlushDeep,
      );
  PastelTone get moss => PastelTone(
        base: isDark ? AppColors.aMossDark : AppColors.aMoss,
        deep: isDark ? AppColors.aMossDeepDark : AppColors.aMossDeep,
      );
  PastelTone get crown => PastelTone(
        base: isDark ? AppColors.aCrownDark : AppColors.aCrown,
        deep: isDark ? AppColors.aCrownDeepDark : AppColors.aCrownDeep,
      );

  // Alias: primary = crown
  Color get primary => crown.deep;
  Color get primaryTint => crown.base;

  /// Background gradient for the page (two soft radial blobs).
  List<Color> get backgroundBlobs => isDark
      ? const [Color(0xFF2A2838), Color(0xFF1F2034)]
      : [AppColors.bgGradientA, AppColors.bgGradientB];
}

class PastelTone {
  final Color base;
  final Color deep;
  const PastelTone({required this.base, required this.deep});
}
