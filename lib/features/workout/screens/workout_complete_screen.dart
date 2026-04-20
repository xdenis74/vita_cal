import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import '../workout_colors.dart';

class WorkoutCompleteScreen extends StatefulWidget {
  final String workoutName;
  final int duration;
  final int exerciseCount;
  final int totalSets;
  final double totalVolume;
  final int estimatedCalories;

  const WorkoutCompleteScreen({
    super.key,
    required this.workoutName,
    required this.duration,
    required this.exerciseCount,
    required this.totalSets,
    required this.totalVolume,
    required this.estimatedCalories,
  });

  @override
  State<WorkoutCompleteScreen> createState() => _WorkoutCompleteScreenState();
}

class _WorkoutCompleteScreenState extends State<WorkoutCompleteScreen>
    with TickerProviderStateMixin {
  late AnimationController _checkController;
  late AnimationController _statsController;
  late AnimationController _confettiController;
  late Animation<double> _checkScale;
  late Animation<double> _checkFade;
  late Animation<double> _ringProgress;
  late Animation<double> _titleFade;

  final List<_ConfettiParticle> _particles = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();

    // Check animation
    _checkController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _checkScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 1.2).chain(
          CurveTween(curve: Curves.easeOutCubic),
        ),
        weight: 60,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.2, end: 1.0).chain(
          CurveTween(curve: Curves.elasticOut),
        ),
        weight: 40,
      ),
    ]).animate(_checkController);

    _checkFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _checkController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ),
    );

    _ringProgress = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _checkController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
      ),
    );

    _titleFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _checkController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
      ),
    );

    // Stats animation
    _statsController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Confetti animation
    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    // Generate confetti particles
    for (int i = 0; i < 40; i++) {
      _particles.add(_ConfettiParticle(
        x: _random.nextDouble(),
        speed: 0.3 + _random.nextDouble() * 0.7,
        size: 4 + _random.nextDouble() * 6,
        color: [
          const Color(0xFF464B65),
          const Color(0xFF6B7AAA),
          const Color(0xFF2E8E5A),
          const Color(0xFF8E7A2E),
          const Color(0xFF5E3A8E),
          const Color(0xFF2E5E8E),
        ][_random.nextInt(6)],
        angle: _random.nextDouble() * 2 * pi,
        rotationSpeed: (_random.nextDouble() - 0.5) * 4,
      ));
    }

    // Sequence animations
    _checkController.forward().then((_) {
      HapticFeedback.heavyImpact();
      _confettiController.forward();
      _statsController.forward();
    });
  }

  @override
  void dispose() {
    _checkController.dispose();
    _statsController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  String _formatDuration(int seconds) {
    final m = seconds ~/ 60;
    return '$m';
  }

  String _formatVolume(double volume) {
    if (volume >= 1000) return '${(volume / 1000).toStringAsFixed(1)}K';
    return volume.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = WorkoutColors.of(context);

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: c.background,
        body: Stack(
          children: [
            // Main content
            SafeArea(
              child: Column(
                children: [
                  const Spacer(flex: 2),

                  // Animated check with ring
                  AnimatedBuilder(
                    animation: _checkController,
                    builder: (context, _) {
                      return Transform.scale(
                        scale: _checkScale.value,
                        child: Opacity(
                          opacity: _checkFade.value,
                          child: SizedBox(
                            width: 100,
                            height: 100,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Ring
                                SizedBox(
                                  width: 100,
                                  height: 100,
                                  child: CircularProgressIndicator(
                                    value: _ringProgress.value,
                                    strokeWidth: 3,
                                    backgroundColor: Colors.transparent,
                                    valueColor:
                                        const AlwaysStoppedAnimation<Color>(
                                      Color(0xFF464B65),
                                    ),
                                    strokeCap: StrokeCap.round,
                                  ),
                                ),
                                // Icon
                                Container(
                                  width: 72,
                                  height: 72,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        const Color(0xFF464B65)
                                            .withValues(alpha: 0.3),
                                        const Color(0xFF464B65)
                                            .withValues(alpha: 0.1),
                                      ],
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: const Icon(
                                    Icons.check_rounded,
                                    size: 40,
                                    color: Color(0xFF464B65),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 24),

                  // Title
                  FadeTransition(
                    opacity: _titleFade,
                    child: Column(
                      children: [
                        Text(
                          l10n.workoutCompleteTitle,
                          style: GoogleFonts.instrumentSerif(
                            fontSize: 34,
                            color: c.primaryText,
                            height: 1.1,
                            letterSpacing: -0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${widget.workoutName} · ${l10n.workoutMinutes(int.parse(_formatDuration(widget.duration)))}',
                          style: TextStyle(
                            fontSize: 14,
                            color: c.tertiaryText,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Stats grid with counter animation
                  AnimatedBuilder(
                    animation: _statsController,
                    builder: (context, _) {
                      final progress = Curves.easeOutCubic
                          .transform(_statsController.value);
                      return Opacity(
                        opacity: progress,
                        child: Transform.translate(
                          offset: Offset(0, 20 * (1 - progress)),
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 32),
                            child: Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: c.card,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: c.border,
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      _AnimatedStatTile(
                                        label: l10n.workoutExercises,
                                        value: widget.exerciseCount,
                                        progress: progress,
                                        icon: Icons.fitness_center,
                                      ),
                                      _AnimatedStatTile(
                                        label: l10n.workoutSets,
                                        value: widget.totalSets,
                                        progress: progress,
                                        icon: Icons.repeat_rounded,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      _AnimatedStatTile(
                                        label: l10n.workoutVolume,
                                        suffix: ' kg',
                                        valueStr:
                                            _formatVolume(widget.totalVolume),
                                        progress: progress,
                                        icon: Icons.monitor_weight_outlined,
                                      ),
                                      _AnimatedStatTile(
                                        label: l10n.workoutCalories,
                                        prefix: '~',
                                        value: widget.estimatedCalories,
                                        progress: progress,
                                        icon: Icons.local_fire_department_rounded,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const Spacer(flex: 3),

                  // Done button
                  AnimatedBuilder(
                    animation: _statsController,
                    builder: (context, child) {
                      final progress = Curves.easeOut
                          .transform(_statsController.value);
                      return Opacity(
                        opacity: progress,
                        child: child,
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          if (context.mounted) context.go('/gym');
                        },
                        child: Container(
                          width: double.infinity,
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF464B65),
                                Color(0xFF3A3F55),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF464B65)
                                    .withValues(alpha: 0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            l10n.workoutSave,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),

            // Confetti overlay
            AnimatedBuilder(
              animation: _confettiController,
              builder: (context, _) {
                if (_confettiController.value == 0) {
                  return const SizedBox.shrink();
                }
                return CustomPaint(
                  size: MediaQuery.of(context).size,
                  painter: _ConfettiPainter(
                    particles: _particles,
                    progress: _confettiController.value,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedStatTile extends StatelessWidget {
  final String label;
  final int? value;
  final String? valueStr;
  final String prefix;
  final String suffix;
  final double progress;
  final IconData icon;

  const _AnimatedStatTile({
    required this.label,
    this.value,
    this.valueStr,
    this.prefix = '',
    this.suffix = '',
    required this.progress,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final displayValue = valueStr ??
        '${(value! * progress).round()}';
    final c = WorkoutColors.of(context);

    return Expanded(
      child: Column(
        children: [
          Icon(
            icon,
            size: 18,
            color: const Color(0xFF464B65),
          ),
          const SizedBox(height: 6),
          Text(
            '$prefix$displayValue$suffix',
            style: GoogleFonts.instrumentSerif(
              fontSize: 28,
              color: c.primaryText,
              height: 1.1,
              letterSpacing: -0.4,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 10,
              color: c.tertiaryText,
              letterSpacing: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ── Confetti ──

class _ConfettiParticle {
  final double x;
  final double speed;
  final double size;
  final Color color;
  final double angle;
  final double rotationSpeed;

  const _ConfettiParticle({
    required this.x,
    required this.speed,
    required this.size,
    required this.color,
    required this.angle,
    required this.rotationSpeed,
  });
}

class _ConfettiPainter extends CustomPainter {
  final List<_ConfettiParticle> particles;
  final double progress;

  _ConfettiPainter({required this.particles, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final opacity = (1.0 - progress).clamp(0.0, 1.0);
      if (opacity <= 0) continue;

      final paint = Paint()
        ..color = p.color.withValues(alpha: opacity * 0.8)
        ..style = PaintingStyle.fill;

      // Position: start from center-top, fall down and spread
      final startX = size.width * 0.5;
      final startY = size.height * 0.2;

      final dx = startX +
          (p.x - 0.5) * size.width * 1.2 * progress +
          sin(p.angle + progress * p.rotationSpeed * 3) * 30;
      final dy = startY + progress * p.speed * size.height * 0.8;

      canvas.save();
      canvas.translate(dx, dy);
      canvas.rotate(p.angle + progress * p.rotationSpeed * 6);

      // Draw rectangle confetti
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.6),
          const Radius.circular(1),
        ),
        paint,
      );

      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter old) =>
      progress != old.progress;
}
