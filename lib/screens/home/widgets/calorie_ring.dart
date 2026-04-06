import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class CalorieRing extends StatefulWidget {
  final int consumed;
  final int target;
  final double size;

  // Macro values (optional — rings render only when targets > 0)
  final double proteinConsumed;
  final int proteinTarget;
  final double carbsConsumed;
  final int carbsTarget;
  final double fatConsumed;
  final int fatTarget;

  const CalorieRing({
    super.key,
    required this.consumed,
    required this.target,
    this.size = 240,
    this.proteinConsumed = 0,
    this.proteinTarget = 0,
    this.carbsConsumed = 0,
    this.carbsTarget = 0,
    this.fatConsumed = 0,
    this.fatTarget = 0,
  });

  @override
  State<CalorieRing> createState() => _CalorieRingState();
}

class _CalorieRingState extends State<CalorieRing>
    with TickerProviderStateMixin {
  static const int _ringCount = 4;
  static const Duration _initialDuration = Duration(milliseconds: 800);
  static const Duration _updateDuration = Duration(milliseconds: 400);
  static const Duration _stagger = Duration(milliseconds: 100);

  final List<AnimationController> _controllers = [];
  final List<Animation<double>> _animations = [];
  bool _isInitialLoad = true;

  final List<double> _previousRatios = [0, 0, 0, 0];

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < _ringCount; i++) {
      final controller = AnimationController(
        vsync: this,
        duration: _initialDuration,
      );
      _controllers.add(controller);
      _animations.add(CurvedAnimation(
        parent: controller,
        curve: Curves.easeOutCubic,
      ));
    }
    _startStaggeredAnimation();
  }

  void _startStaggeredAnimation() {
    for (int i = 0; i < _ringCount; i++) {
      Future.delayed(_stagger * i, () {
        if (mounted) _controllers[i].forward(from: 0);
      });
    }
  }

  @override
  void didUpdateWidget(CalorieRing oldWidget) {
    super.didUpdateWidget(oldWidget);

    final bool changed = oldWidget.consumed != widget.consumed ||
        oldWidget.target != widget.target ||
        oldWidget.proteinConsumed != widget.proteinConsumed ||
        oldWidget.proteinTarget != widget.proteinTarget ||
        oldWidget.carbsConsumed != widget.carbsConsumed ||
        oldWidget.carbsTarget != widget.carbsTarget ||
        oldWidget.fatConsumed != widget.fatConsumed ||
        oldWidget.fatTarget != widget.fatTarget;

    if (changed) {
      _previousRatios[0] = _currentCalorieRatio(oldWidget);
      _previousRatios[1] = _macroRatio(
          oldWidget.proteinConsumed, oldWidget.proteinTarget);
      _previousRatios[2] =
          _macroRatio(oldWidget.carbsConsumed, oldWidget.carbsTarget);
      _previousRatios[3] =
          _macroRatio(oldWidget.fatConsumed, oldWidget.fatTarget);

      _isInitialLoad = false;
      for (int i = 0; i < _ringCount; i++) {
        _controllers[i].duration = _updateDuration;
        _animations[i] = CurvedAnimation(
          parent: _controllers[i],
          curve: Curves.easeInOutCubic,
        );
        _controllers[i].forward(from: 0);
      }
    }
  }

  double _currentCalorieRatio(CalorieRing w) {
    if (w.target <= 0) return 0;
    return w.consumed / w.target;
  }

  double _macroRatio(double consumed, int target) {
    if (target <= 0) return 0;
    return consumed / target;
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  double _animatedRatio(int index, double targetRatio) {
    final t = _animations[index].value;
    if (_isInitialLoad) {
      return targetRatio * t;
    }
    return lerpDouble(_previousRatios[index], targetRatio, t) ?? targetRatio;
  }

  @override
  Widget build(BuildContext context) {
    final remaining = (widget.target - widget.consumed).clamp(0, 999999);
    final formatter = NumberFormat('#,###');
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Adaptive text colors
    final numberColor = isDark ? AppColors.darkText : AppColors.primary;
    final labelColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.primary.withValues(alpha: 0.65);
    final subLabelColor = isDark
        ? AppColors.darkTextTertiary
        : AppColors.primary.withValues(alpha: 0.45);

    // Target ratios
    final calorieRatio = _currentCalorieRatio(widget);
    final proteinRatio =
        _macroRatio(widget.proteinConsumed, widget.proteinTarget);
    final carbsRatio = _macroRatio(widget.carbsConsumed, widget.carbsTarget);
    final fatRatio = _macroRatio(widget.fatConsumed, widget.fatTarget);

    // Brighter ring colors for dark mode
    final calorieColor = isDark ? AppColors.primary400 : AppColors.primary;
    final proteinColor = isDark ? const Color(0xFF7DB396) : AppColors.protein;
    final carbsColor = isDark ? const Color(0xFFE8C9A0) : AppColors.carbs;
    final fatColor = isDark ? const Color(0xFFB09ABF) : AppColors.fat;

    return AnimatedBuilder(
      animation: Listenable.merge(_controllers),
      builder: (context, _) {
        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(widget.size, widget.size),
                painter: _ConcentricRingPainter(
                  calorieRatio: _animatedRatio(0, calorieRatio),
                  proteinRatio: _animatedRatio(1, proteinRatio),
                  carbsRatio: _animatedRatio(2, carbsRatio),
                  fatRatio: _animatedRatio(3, fatRatio),
                  calorieColor: calorieColor,
                  proteinColor: proteinColor,
                  carbsColor: carbsColor,
                  fatColor: fatColor,
                ),
              ),
              // Center text
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    formatter.format(remaining),
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                      color: numberColor,
                      height: 1.0,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppLocalizations.of(context).calorieRemaining,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: labelColor,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    AppLocalizations.of(context).calorieOf(formatter.format(widget.target)),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: subLabelColor,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Painter — four concentric arcs (calories, protein, carbs, fat)
// ═══════════════════════════════════════════════════════════════════════════════

class _ConcentricRingPainter extends CustomPainter {
  final double calorieRatio;
  final double proteinRatio;
  final double carbsRatio;
  final double fatRatio;
  final Color calorieColor;
  final Color proteinColor;
  final Color carbsColor;
  final Color fatColor;

  static const double _calorieStroke = 16.0;
  static const double _macroStroke = 10.0;
  static const double _gap = 6.0;
  static const double _startAngle = -pi / 2;

  _ConcentricRingPainter({
    required this.calorieRatio,
    required this.proteinRatio,
    required this.carbsRatio,
    required this.fatRatio,
    required this.calorieColor,
    required this.proteinColor,
    required this.carbsColor,
    required this.fatColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = (size.width / 2) - (_calorieStroke / 2);

    // Ring 1: Calories (outermost)
    _drawRing(
      canvas: canvas,
      center: center,
      radius: outerRadius,
      strokeWidth: _calorieStroke,
      fillColor: calorieColor,
      trackColor: calorieColor.withValues(alpha: 0.15),
      ratio: calorieRatio,
    );

    // Ring 2: Protein
    final proteinRadius =
        outerRadius - (_calorieStroke / 2) - _gap - (_macroStroke / 2);
    _drawRing(
      canvas: canvas,
      center: center,
      radius: proteinRadius,
      strokeWidth: _macroStroke,
      fillColor: proteinColor,
      trackColor: proteinColor.withValues(alpha: 0.15),
      ratio: proteinRatio,
    );

    // Ring 3: Carbs
    final carbsRadius =
        proteinRadius - (_macroStroke / 2) - _gap - (_macroStroke / 2);
    _drawRing(
      canvas: canvas,
      center: center,
      radius: carbsRadius,
      strokeWidth: _macroStroke,
      fillColor: carbsColor,
      trackColor: carbsColor.withValues(alpha: 0.15),
      ratio: carbsRatio,
    );

    // Ring 4: Fat (innermost)
    final fatRadius =
        carbsRadius - (_macroStroke / 2) - _gap - (_macroStroke / 2);
    _drawRing(
      canvas: canvas,
      center: center,
      radius: fatRadius,
      strokeWidth: _macroStroke,
      fillColor: fatColor,
      trackColor: fatColor.withValues(alpha: 0.15),
      ratio: fatRatio,
    );
  }

  void _drawRing({
    required Canvas canvas,
    required Offset center,
    required double radius,
    required double strokeWidth,
    required Color fillColor,
    required Color trackColor,
    required double ratio,
  }) {
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Track (full circle background)
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, trackPaint);

    if (ratio <= 0) return;

    final sweepAngle = 2 * pi * ratio.clamp(0.0, 1.5);

    final fillPaint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, _startAngle, sweepAngle, false, fillPaint);

    // Glow at the tip when > 60%
    if (ratio > 0.6) {
      final glowIntensity = ((ratio - 0.6) / 0.4).clamp(0.0, 1.0);
      final endAngle = _startAngle + sweepAngle;
      final tipX = center.dx + radius * cos(endAngle);
      final tipY = center.dy + radius * sin(endAngle);
      final tipOffset = Offset(tipX, tipY);

      final outerGlow = Paint()
        ..color = fillColor.withValues(alpha: 0.35 * glowIntensity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14);
      canvas.drawCircle(tipOffset, strokeWidth * 0.9, outerGlow);

      final innerGlow = Paint()
        ..color = fillColor.withValues(alpha: 0.55 * glowIntensity)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);
      canvas.drawCircle(tipOffset, strokeWidth * 0.45, innerGlow);
    }

    // Overlap glow when exceeding 100%
    if (ratio > 1.0) {
      final overlapSweep = 2 * pi * (ratio - 1.0).clamp(0.0, 0.5);
      final overlapGlow = Paint()
        ..color = fillColor.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth + 6
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
      canvas.drawArc(rect, _startAngle, overlapSweep, false, overlapGlow);
    }
  }

  @override
  bool shouldRepaint(_ConcentricRingPainter oldDelegate) {
    return oldDelegate.calorieRatio != calorieRatio ||
        oldDelegate.proteinRatio != proteinRatio ||
        oldDelegate.carbsRatio != carbsRatio ||
        oldDelegate.fatRatio != fatRatio ||
        oldDelegate.calorieColor != calorieColor;
  }
}
