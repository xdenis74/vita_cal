import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Claude Design radial score ring — used in Wellness hero card.
///
/// Dual-state: `building` shows orange/peach gradient (X/7 days logged),
/// `full` shows mint/sky gradient (score/100).
class ScoreRing extends StatelessWidget {
  final int value;
  final int max;
  final double size;
  final bool building;

  const ScoreRing({
    super.key,
    required this.value,
    required this.max,
    this.size = 124,
    this.building = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size.square(size),
            painter: _ScoreRingPainter(
              progress: (value / max).clamp(0.0, 1.0),
              building: building,
            ),
          ),
          _centerContent(),
        ],
      ),
    );
  }

  Widget _centerContent() {
    if (building) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '$value',
                  style: GoogleFonts.instrumentSerif(
                    fontSize: 42,
                    color: Colors.white,
                    height: 1.0,
                    letterSpacing: -0.6,
                  ),
                ),
                TextSpan(
                  text: '/$max',
                  style: GoogleFonts.instrumentSerif(
                    fontSize: 22,
                    color: Colors.white.withValues(alpha: 0.55),
                    height: 1.0,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 3),
          Text(
            'ZILE',
            style: GoogleFonts.jetBrainsMono(
              fontSize: 9,
              color: Colors.white.withValues(alpha: 0.55),
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$value',
          style: GoogleFonts.instrumentSerif(
            fontSize: 52,
            color: Colors.white,
            height: 1.0,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          '/$max',
          style: GoogleFonts.jetBrainsMono(
            fontSize: 9,
            color: Colors.white.withValues(alpha: 0.55),
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _ScoreRingPainter extends CustomPainter {
  final double progress;
  final bool building;

  _ScoreRingPainter({required this.progress, required this.building});

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 9.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Track
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = Colors.white.withValues(alpha: 0.08);
    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0) return;

    // Gradient progress arc
    final gradient = building
        ? const SweepGradient(
            startAngle: -math.pi / 2,
            endAngle: math.pi * 3 / 2,
            colors: [Color(0xFFF5C8A4), Color(0xFFE89A7D)],
          )
        : const SweepGradient(
            startAngle: -math.pi / 2,
            endAngle: math.pi * 3 / 2,
            colors: [Color(0xFFCBDBE6), Color(0xFFB8E0C3), Color(0xFF8DC9A0)],
            stops: [0.0, 0.45, 1.0],
          );

    final rect = Rect.fromCircle(center: center, radius: radius);
    final progressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = gradient.createShader(rect);

    final sweep = 2 * math.pi * progress;
    canvas.drawArc(rect, -math.pi / 2, sweep, false, progressPaint);

    // White dot at end of progress
    final angle = -math.pi / 2 + sweep;
    final dotCenter = Offset(
      center.dx + radius * math.cos(angle),
      center.dy + radius * math.sin(angle),
    );
    final dotPaint = Paint()..color = Colors.white;
    canvas.drawCircle(dotCenter, strokeWidth / 2 + 1.5, dotPaint);
  }

  @override
  bool shouldRepaint(_ScoreRingPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.building != building;
}
