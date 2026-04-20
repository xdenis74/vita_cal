import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/pastel_palette.dart';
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
    final p = PastelPalette.of(context);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: p.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: p.line2),
        boxShadow: p.isDark
            ? null
            : [
                BoxShadow(
                  color: const Color(0xFF1B1A17).withValues(alpha: 0.03),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
                BoxShadow(
                  color: const Color(0xFF1B1A17).withValues(alpha: 0.04),
                  blurRadius: 14,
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
              color: p.lilac.deep,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _MacroBar(
              label: AppLocalizations.of(context).macroCarbs,
              consumed: carbsConsumed,
              target: carbsTarget,
              color: p.peach.deep,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _MacroBar(
              label: AppLocalizations.of(context).macroFat,
              consumed: fatConsumed,
              target: fatTarget,
              color: p.mint.deep,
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

  const _MacroBar({
    required this.label,
    required this.consumed,
    required this.target,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    final progress = target > 0 ? (consumed / target).clamp(0.0, 1.0) : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: GoogleFonts.jetBrainsMono(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: p.ink3,
            letterSpacing: 1.2,
          ),
          textAlign: TextAlign.left,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            // Serif number
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: consumed),
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) {
                return Text(
                  '${value.round()}',
                  style: GoogleFonts.instrumentSerif(
                    fontSize: 28,
                    color: p.ink1,
                    height: 1.0,
                    letterSpacing: -0.5,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                );
              },
            ),
            const SizedBox(width: 2),
            Text(
              '/ ${target}g',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 10,
                color: p.ink3,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Progress bar — pastel deep color
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: progress),
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) {
            return Container(
              height: 4,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: value,
                  heightFactor: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
