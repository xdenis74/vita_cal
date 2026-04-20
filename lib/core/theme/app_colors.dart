import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ═══════════════════════════════════════════════════════════════
  // PRIMARY — Crown Blue Family
  // HSL ~228°/17%/33% — trust, sophistication, calm focus
  // Use on ~30% of interface (icons, text, subtle elements)
  // ═══════════════════════════════════════════════════════════════
  static const Color primary900 = Color(0xFF1A1D28);
  static const Color primary800 = Color(0xFF272B3D);
  static const Color primary700 = Color(0xFF343852);
  static const Color primary = Color(0xFF464B65); // Brand color
  static const Color primary500 = Color(0xFF5A5F7A);
  static const Color primary400 = Color(0xFF71768F);
  static const Color primary300 = Color(0xFF8E92A7);
  static const Color primary200 = Color(0xFFB0B3C2);
  static const Color primary100 = Color(0xFFD3D5DE);
  static const Color primary50 = Color(0xFFECEDF1);

  // Legacy alias
  static const Color accent = primary;
  static const Color accentLight = primary500;
  static const Color accentDark = primary700;
  static const Color accentSurface = primary50;

  // ═══════════════════════════════════════════════════════════════
  // ACCENT — Coral Energy (complementary to Crown Blue)
  // CTAs, progress ring fills, achievements — energy & motivation
  // ═══════════════════════════════════════════════════════════════
  static const Color coral700 = Color(0xFFC4512A);
  static const Color coral = Color(0xFFE8734A); // Primary accent
  static const Color coral300 = Color(0xFFF4AA8F);
  static const Color coral100 = Color(0xFFFDE8DE);

  // ═══════════════════════════════════════════════════════════════
  // TERTIARY — Teal Vitality
  // Secondary charts, wellness, streaks
  // ═══════════════════════════════════════════════════════════════
  static const Color teal = Color(0xFF2BA89E);
  static const Color teal300 = Color(0xFF80D8D1);
  static const Color teal100 = Color(0xFFD4F2EF);

  // ═══════════════════════════════════════════════════════════════
  // SEMANTIC
  // ═══════════════════════════════════════════════════════════════
  static const Color success = Color(0xFF22B573);
  static const Color successLight = Color(0xFFD4F5E4);
  static const Color warning = Color(0xFFF0A83C);
  static const Color warningLight = Color(0xFFFDF0D4);
  static const Color error = Color(0xFFE04444);
  static const Color errorLight = Color(0xFFFDD8D8);

  // Legacy alias
  static const Color destructive = error;

  // ═══════════════════════════════════════════════════════════════
  // MACRO-SPECIFIC
  // Visually distinct, accessible on light & dark
  // ═══════════════════════════════════════════════════════════════
  static const Color calorieColor = primary; // Crown Blue — primary metric
  static const Color protein = Color(0xFF5B8A72); // Sage Green — growth
  static const Color carbs = Color(0xFFD4A574); // Warm Amber — energy
  static const Color fat = Color(0xFF8B6F9C); // Muted Purple — complementary

  // ═══════════════════════════════════════════════════════════════
  // HEALTH SCORES — always positive, never red
  // ═══════════════════════════════════════════════════════════════
  static const Color healthGreen = Color(0xFF22B573);
  static const Color healthYellow = Color(0xFFF0A83C);
  static const Color healthOrange = Color(0xFFE8734A);

  // ═══════════════════════════════════════════════════════════════
  // WATER
  // ═══════════════════════════════════════════════════════════════
  static const Color water = Color(0xFF5B8FAF);

  // ═══════════════════════════════════════════════════════════════
  // LIGHT MODE SURFACES
  // ═══════════════════════════════════════════════════════════════
  static const Color lightBackground = Color(0xFFF8F8FA);
  static const Color lightSurface = Color(0xFFF2F2F6);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightText = Color(0xFF1C1E27);
  static const Color lightTextSecondary = Color(0xFF5A5F7A); // primary500
  static const Color lightTextTertiary = Color(0xFF8E92A7); // primary300
  static const Color lightTextDisabled = Color(0xFFB0B3C2); // primary200
  static const Color lightDivider = Color(0xFFE4E5EB);
  static const Color lightIconPrimary = Color(0xFF464B65); // Crown Blue
  static const Color lightIconSecondary = Color(0xFF8E92A7);

  // ═══════════════════════════════════════════════════════════════
  // DARK MODE SURFACES
  // Near-black with subtle Crown Blue undertone
  // ═══════════════════════════════════════════════════════════════
  static const Color darkBackground = Color(0xFF0F1014);
  static const Color darkSurface = Color(0xFF1E2028);
  static const Color darkCard = Color(0xFF1E2028);
  static const Color darkCardElevated = Color(0xFF272B3D); // primary800
  static const Color darkText = Color(0xFFF0F0F4);
  static const Color darkTextSecondary = Color(0xFFA4A7B5);
  static const Color darkTextTertiary = Color(0xFF6B6F82);
  static const Color darkDivider = Color(0xFF2A2D3A);
  static const Color darkIconPrimary = Color(0xFF8E92A7);
  static const Color darkIconSecondary = Color(0xFF6B6F82);

  // ═══════════════════════════════════════════════════════════════
  // CALORIE RING
  // Crown Blue track, gradient fill
  // ═══════════════════════════════════════════════════════════════
  static const Color ringTrack = Color(0x26464B65); // Crown Blue 15%
  static const Color ringFill = primary;
  static const Color ringGreenStart = Color(0xFF464B65);
  static const Color ringGreenEnd = Color(0xFF5A5F7A);
  static const Color ringYellowStart = Color(0xFFF0A83C);
  static const Color ringYellowEnd = Color(0xFFE8734A);
  static const Color ringCoralStart = Color(0xFFE8734A);
  static const Color ringCoralEnd = Color(0xFFC4512A);

  // ═══════════════════════════════════════════════════════════════
  // VIBRANT ACCENTS (categories, gradients, variety)
  // ═══════════════════════════════════════════════════════════════
  static const Color warmOrange = Color(0xFFE8734A);
  static const Color softPink = Color(0xFFF4AA8F);
  static const Color mintGreen = Color(0xFF2BA89E);
  static const Color goldenYellow = Color(0xFFF0A83C);
  static const Color lavender = Color(0xFF8B6F9C);
  static const Color peach = Color(0xFFF4AA8F);
  static const Color skyBlue = Color(0xFF80D8D1);

  // ═══════════════════════════════════════════════════════════════
  // CLAUDE DESIGN — SOFT PASTEL PALETTE
  // Warm cream backgrounds, pastel accents, Crown Blue primary
  // Two tones per accent: base (fill) + deep (text/icon/ring)
  // ═══════════════════════════════════════════════════════════════

  // Page & canvas (light mode)
  static const Color pageCream = Color(0xFFEFECE4);
  static const Color canvasCream = Color(0xFFF5F2EA);
  static const Color bgGradientA = Color(0xFFE6E2D3);
  static const Color bgGradientB = Color(0xFFE4DEEA);

  // Ink (text) scale — light mode
  static const Color inkInverse = Color(0xFFF4F2ED); // dark mode text
  static const Color inkPrimary = Color(0xFF1B1A17);
  static const Color inkSecondary = Color(0xFF56544E);
  static const Color inkTertiary = Color(0xFF8B877E);

  // Page & canvas (dark mode)
  static const Color pageDark = Color(0xFF121218);
  static const Color canvasDark = Color(0xFF1A1A22);
  static const Color cardDark = Color(0xFF1E1E28);
  static const Color cardDark2 = Color(0xFF24242F);
  static const Color inkDarkSecondary = Color(0xFFB4B0A8);
  static const Color inkDarkTertiary = Color(0xFF6E6A62);

  // Pastel accents — base
  static const Color aMint = Color(0xFFC9E4D1);
  static const Color aPeach = Color(0xFFF5D4C2);
  static const Color aLilac = Color(0xFFDDD2E9);
  static const Color aSand = Color(0xFFEADFC6);
  static const Color aSky = Color(0xFFCBDBE6);
  static const Color aBlush = Color(0xFFF1D1D7);
  static const Color aMoss = Color(0xFFD4DDBF);
  static const Color aCrown = Color(0xFFC9D1E4);

  // Pastel accents — deep (text/icon/ring)
  static const Color aMintDeep = Color(0xFF6E9E80);
  static const Color aPeachDeep = Color(0xFFC98668);
  static const Color aLilacDeep = Color(0xFF8A77B5);
  static const Color aSandDeep = Color(0xFFAF9668);
  static const Color aSkyDeep = Color(0xFF6B8FA8);
  static const Color aBlushDeep = Color(0xFFB8757E);
  static const Color aMossDeep = Color(0xFF7B9055);
  static const Color aCrownDeep = Color(0xFF4C516C); // PRIMARY

  // Dark mode pastel variants (muted, same hue family)
  static const Color aMintDark = Color(0xFF2D4A3A);
  static const Color aPeachDark = Color(0xFF4A2F22);
  static const Color aLilacDark = Color(0xFF3A2F4E);
  static const Color aSandDark = Color(0xFF3E3626);
  static const Color aSkyDark = Color(0xFF253847);
  static const Color aBlushDark = Color(0xFF4A2A32);
  static const Color aMossDark = Color(0xFF2E3820);
  static const Color aCrownDark = Color(0xFF2E3348);

  static const Color aMintDeepDark = Color(0xFF9FD4B0);
  static const Color aPeachDeepDark = Color(0xFFEBB094);
  static const Color aLilacDeepDark = Color(0xFFC5B0E0);
  static const Color aSandDeepDark = Color(0xFFD4BF93);
  static const Color aSkyDeepDark = Color(0xFFA2C2D6);
  static const Color aBlushDeepDark = Color(0xFFE8A5AE);
  static const Color aMossDeepDark = Color(0xFFB4C490);
  static const Color aCrownDeepDark = Color(0xFFA5AAC2);

  static const List<List<Color>> categoryGradients = [
    [Color(0xFF464B65), Color(0xFF5A5F7A)], // Crown Blue
    [Color(0xFFE8734A), Color(0xFFF4AA8F)], // Coral
    [Color(0xFF2BA89E), Color(0xFF80D8D1)], // Teal
    [Color(0xFF5B8A72), Color(0xFF7DB396)], // Sage Green
    [Color(0xFFD4A574), Color(0xFFE8C9A0)], // Warm Amber
    [Color(0xFF8B6F9C), Color(0xFFB09ABF)], // Muted Purple
    [Color(0xFFF0A83C), Color(0xFFF4C77D)], // Golden
    [Color(0xFF5B8FAF), Color(0xFF89B8D0)], // Water Blue
  ];

  // ═══════════════════════════════════════════════════════════════
  // GRADIENT HELPERS
  // ═══════════════════════════════════════════════════════════════
  static LinearGradient get accentGradient => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primary, primary500],
      );

  static LinearGradient get coralGradient => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [coral, coral300],
      );

  static LinearGradient get ringGradient => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [primary, primary500],
      );
}
