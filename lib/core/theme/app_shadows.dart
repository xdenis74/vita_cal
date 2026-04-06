import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Elevation shadow system
class AppShadows {
  AppShadows._();

  // ── Level 1 — Subtle (resting cards) ──
  static const List<BoxShadow> subtle = [
    BoxShadow(
      color: Color(0x0F000000),
      offset: Offset(0, 1),
      blurRadius: 3,
    ),
  ];

  // ── Level 2 — Raised (interactive cards, food cards) ──
  static const List<BoxShadow> raised = [
    BoxShadow(
      color: Color(0x14000000),
      offset: Offset(0, 2),
      blurRadius: 8,
    ),
  ];

  // ── Level 3 — Floating (FAB, tooltips) ──
  static const List<BoxShadow> floating = [
    BoxShadow(
      color: Color(0x1F000000),
      offset: Offset(0, 4),
      blurRadius: 16,
    ),
  ];

  // ── Level 4 — Overlay (bottom sheets, modals) ──
  static const List<BoxShadow> overlay = [
    BoxShadow(
      color: Color(0x29000000),
      offset: Offset(0, 8),
      blurRadius: 24,
    ),
  ];

  // ── Branded shadow (CTA buttons, FAB) ──
  static List<BoxShadow> branded = [
    BoxShadow(
      color: AppColors.primary.withValues(alpha: 0.25),
      offset: const Offset(0, 4),
      blurRadius: 12,
    ),
  ];

  // ── Premium layered shadow ──
  static const List<BoxShadow> premium = [
    BoxShadow(
      color: Color(0x0A000000),
      offset: Offset(0, 1),
      blurRadius: 2,
    ),
    BoxShadow(
      color: Color(0x14000000),
      offset: Offset(0, 4),
      blurRadius: 12,
    ),
  ];
}
