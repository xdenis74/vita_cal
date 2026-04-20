import 'package:flutter/material.dart';

/// 8-point grid spacing system
class AppSpacing {
  AppSpacing._();

  // ── Scale ──
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 40;
  static const double xxxxl = 48;

  // ── Screen margins ──
  static const double screenH = 16;

  // ── Card ──
  static const double cardPadding = 16;

  // ── Corner radius ──
  static const double radiusChip = 8;
  static const double radiusInput = 12;
  static const double radiusCard = 16;
  static const double radiusButton = 14;
  static const double radiusSheet = 20;
  static const double radiusModal = 24;

  // ── Convenience EdgeInsets ──
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: screenH,
  );
  static const EdgeInsets cardInsets = EdgeInsets.all(cardPadding);
}
