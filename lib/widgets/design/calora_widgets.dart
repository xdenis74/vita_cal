import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/pastel_palette.dart';

/// Serif text — Instrument Serif, optionally italic (editorial style).
class SerifText extends StatelessWidget {
  final String text;
  final double size;
  final Color? color;
  final bool italic;
  final FontWeight? weight;
  final double? letterSpacing;
  final double? height;
  final TextAlign? align;
  final int? maxLines;
  final TextOverflow? overflow;

  const SerifText(
    this.text, {
    super.key,
    this.size = 22,
    this.color,
    this.italic = false,
    this.weight,
    this.letterSpacing,
    this.height,
    this.align,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    return Text(
      text,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      style: GoogleFonts.instrumentSerif(
        fontSize: size,
        color: color ?? p.ink1,
        fontWeight: weight ?? FontWeight.w400,
        fontStyle: italic ? FontStyle.italic : FontStyle.normal,
        letterSpacing: letterSpacing ?? -size * 0.01,
        height: height ?? 1.15,
      ),
    );
  }
}

/// Mono kicker — JetBrains Mono, uppercase, tight letterspacing.
class MonoKicker extends StatelessWidget {
  final String text;
  final double size;
  final Color? color;
  final double letterSpacing;

  const MonoKicker(
    this.text, {
    super.key,
    this.size = 11,
    this.color,
    this.letterSpacing = 1.2,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    return Text(
      text.toUpperCase(),
      style: GoogleFonts.jetBrainsMono(
        fontSize: size,
        color: color ?? p.ink3,
        letterSpacing: letterSpacing,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

/// Mono numeric label (e.g. "60/100 XP", "08:24").
class MonoLabel extends StatelessWidget {
  final String text;
  final double size;
  final Color? color;
  final FontWeight? weight;

  const MonoLabel(
    this.text, {
    super.key,
    this.size = 10,
    this.color,
    this.weight,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    return Text(
      text,
      style: GoogleFonts.jetBrainsMono(
        fontSize: size,
        color: color ?? p.ink3,
        fontWeight: weight ?? FontWeight.w400,
      ),
    );
  }
}

/// Calora card — white/dark card with subtle shadow, 22pt radius.
class CaloraCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets? margin;
  final double radius;
  final Color? background;
  final Gradient? gradient;
  final VoidCallback? onTap;
  final bool bordered;

  const CaloraCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.margin,
    this.radius = 22,
    this.background,
    this.gradient,
    this.onTap,
    this.bordered = true,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    final content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? (background ?? p.card) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        border: bordered ? Border.all(color: p.line2) : null,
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
      child: child,
    );
    final wrapped = onTap != null
        ? GestureDetector(onTap: onTap, child: content)
        : content;
    return margin != null ? Padding(padding: margin!, child: wrapped) : wrapped;
  }
}

/// Progress bar — thin, rounded, animated width.
class CaloraBar extends StatelessWidget {
  final double progress;
  final Color? color;
  final Gradient? gradient;
  final double height;

  const CaloraBar({
    super.key,
    required this.progress,
    this.color,
    this.gradient,
    this.height = 6,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    final clamped = progress.clamp(0.0, 1.0);
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: p.isDark
            ? Colors.white.withValues(alpha: 0.06)
            : const Color(0xFF1B1A17).withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: AnimatedFractionallySizedBox(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
          widthFactor: clamped,
          heightFactor: 1,
          child: Container(
            decoration: BoxDecoration(
              color: gradient == null ? (color ?? p.primary) : null,
              gradient: gradient,
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ),
      ),
    );
  }
}

/// Chip — pill-shaped button/tag.
class CaloraChip extends StatelessWidget {
  final String label;
  final bool active;
  final Color? bg;
  final Color? fg;
  final VoidCallback? onTap;

  const CaloraChip({
    super.key,
    required this.label,
    this.active = false,
    this.bg,
    this.fg,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    final background =
        bg ??
        (active
            ? p.ink1
            : (p.isDark
                  ? Colors.white.withValues(alpha: 0.06)
                  : const Color(0xFF1B1A17).withValues(alpha: 0.05)));
    final foreground = fg ?? (active ? p.card : p.ink2);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: foreground,
            letterSpacing: -0.1,
          ),
        ),
      ),
    );
  }
}

/// Segmented control — iOS-style two+ option selector.
class CaloraSegmented<T> extends StatelessWidget {
  final List<CaloraSegment<T>> options;
  final T value;
  final ValueChanged<T> onChanged;

  const CaloraSegmented({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    return Container(
      height: 34,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: p.isDark
            ? Colors.white.withValues(alpha: 0.06)
            : const Color(0xFF1B1A17).withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: options.map((o) {
          final active = o.value == value;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(o.value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                decoration: BoxDecoration(
                  color: active ? p.card : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.08),
                            blurRadius: 3,
                            offset: const Offset(0, 1),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: Text(
                  o.label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    color: active ? p.ink1 : p.ink2,
                    letterSpacing: -0.1,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class CaloraSegment<T> {
  final T value;
  final String label;
  const CaloraSegment({required this.value, required this.label});
}

/// Concentric ring stack — up to 4 rings with progress.
class RingStack extends StatelessWidget {
  final double size;
  final double strokeWidth;
  final double gap;
  final List<RingData> rings;

  const RingStack({
    super.key,
    required this.rings,
    this.size = 160,
    this.strokeWidth = 14,
    this.gap = 4,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    return CustomPaint(
      size: Size.square(size),
      painter: _RingStackPainter(
        rings: rings,
        strokeWidth: strokeWidth,
        gap: gap,
        trackColor: p.isDark
            ? Colors.white.withValues(alpha: 0.05)
            : const Color(0xFF1B1A17).withValues(alpha: 0.05),
      ),
    );
  }
}

class RingData {
  final double progress;
  final Color color;
  final Color? track;
  const RingData({required this.progress, required this.color, this.track});
}

class _RingStackPainter extends CustomPainter {
  final List<RingData> rings;
  final double strokeWidth;
  final double gap;
  final Color trackColor;

  _RingStackPainter({
    required this.rings,
    required this.strokeWidth,
    required this.gap,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    for (var i = 0; i < rings.length; i++) {
      final ring = rings[i];
      final radius =
          (size.width / 2) - strokeWidth / 2 - i * (strokeWidth + gap);
      if (radius <= 0) continue;

      // Track
      final trackPaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..color = ring.track ?? trackColor;
      canvas.drawCircle(center, radius, trackPaint);

      // Progress
      final clamped = ring.progress.clamp(0.0, 1.0);
      if (clamped > 0) {
        final progressPaint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.round
          ..color = ring.color;
        final sweep = 2 * math.pi * clamped;
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: radius),
          -math.pi / 2,
          sweep,
          false,
          progressPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_RingStackPainter oldDelegate) =>
      oldDelegate.rings != rings;
}

/// Ghost icon button — 36pt round, transparent-ish background.
class GhostButton extends StatelessWidget {
  final IconData icon;
  final double size;
  final VoidCallback? onTap;

  const GhostButton({
    super.key,
    required this.icon,
    this.size = 36,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: p.isDark
              ? Colors.white.withValues(alpha: 0.06)
              : Colors.white.withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: p.line2),
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 18, color: p.ink2),
      ),
    );
  }
}

/// Soft avatar with initial letter.
class SoftAvatar extends StatelessWidget {
  final String initial;
  final double size;
  final Color? bg;
  final Color? fg;

  const SoftAvatar({
    super.key,
    required this.initial,
    this.size = 36,
    this.bg,
    this.fg,
  });

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg ?? p.sand.base,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.8),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        initial.isEmpty ? '?' : initial[0].toUpperCase(),
        style: TextStyle(
          fontFamily: '-apple-system',
          fontSize: size * 0.38,
          fontWeight: FontWeight.w600,
          color: fg ?? p.sand.deep,
        ),
      ),
    );
  }
}
