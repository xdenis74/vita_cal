import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/haptics.dart';
import '../services/variable_rewards_service.dart';

class LongevityMilestoneOverlay extends StatefulWidget {
  final VariableReward reward;
  final int score;
  final VoidCallback? onDismiss;

  const LongevityMilestoneOverlay({
    super.key,
    required this.reward,
    required this.score,
    this.onDismiss,
  });

  @override
  State<LongevityMilestoneOverlay> createState() =>
      _LongevityMilestoneOverlayState();
}

class _LongevityMilestoneOverlayState extends State<LongevityMilestoneOverlay>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scoreController;
  late AnimationController _particleController;
  late AnimationController _contentController;
  late Animation<double> _fadeIn;
  late Animation<int> _scoreCount;
  late Animation<double> _scoreScale;
  late Animation<double> _contentSlide;
  late Animation<double> _contentFade;
  late List<_RisingParticle> _particles;
  final _random = Random();

  static const _particleCount = 35;

  @override
  void initState() {
    super.initState();
    Haptics.heavy();

    // Fade in
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeIn = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);

    // Score counting animation with spring
    _scoreController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    final int startScore = (widget.score ~/ 5) * 5 - 5;
    _scoreCount = IntTween(
      begin: startScore.clamp(0, 100),
      end: widget.score,
    ).animate(CurvedAnimation(parent: _scoreController, curve: Curves.easeOut));
    _scoreScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _scoreController, curve: Curves.elasticOut),
    );

    // Content slide up
    _contentController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _contentSlide = Tween<double>(begin: 40.0, end: 0.0).animate(
      CurvedAnimation(parent: _contentController, curve: Curves.easeOut),
    );
    _contentFade = CurvedAnimation(
      parent: _contentController,
      curve: Curves.easeIn,
    );

    // Rising particles
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    );
    _particles = List.generate(_particleCount, (_) => _generateParticle());

    // Start sequence
    _fadeController.forward().then((_) {
      _scoreController.forward();
      _particleController.forward();
      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) _contentController.forward();
      });
    });

    // Auto-dismiss after 4 seconds
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) _dismiss();
    });
  }

  _RisingParticle _generateParticle() {
    const colors = [
      AppColors.accent,
      AppColors.accentLight,
      AppColors.mintGreen,
      AppColors.lavender,
      AppColors.skyBlue,
    ];
    return _RisingParticle(
      startX: _random.nextDouble(),
      startY: 1.0 + _random.nextDouble() * 0.2,
      size: 3 + _random.nextDouble() * 5,
      color: colors[_random.nextInt(colors.length)],
      driftX: (_random.nextDouble() - 0.5) * 0.15,
      speed: -0.4 - _random.nextDouble() * 0.6,
      delay: _random.nextDouble() * 0.4,
      rotation: _random.nextDouble() * 2 * pi,
      rotationSpeed: (_random.nextDouble() - 0.5) * 4,
    );
  }

  void _dismiss() {
    _fadeController.reverse().then((_) {
      if (mounted) widget.onDismiss?.call();
    });
  }

  void _shareProgress() {
    Haptics.light();
    Clipboard.setData(
      ClipboardData(
        text:
            'Longevity Score: ${widget.score}/100 pe Calora Ai! Scorul meu creste!',
      ),
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Copiat! Poți trimite prietenilor.'),
          backgroundColor: AppColors.accent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      _dismiss();
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scoreController.dispose();
    _particleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: _dismiss,
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _fadeController,
          _scoreController,
          _particleController,
          _contentController,
        ]),
        builder: (context, _) {
          return Stack(
            children: [
              // Dark overlay
              Positioned.fill(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.75 * _fadeIn.value),
                ),
              ),

              // Rising accent particles
              Positioned.fill(
                child: CustomPaint(
                  painter: _RisingParticlePainter(
                    progress: _particleController.value,
                    particles: _particles,
                    opacity: _fadeIn.value,
                  ),
                ),
              ),

              // Center content
              Center(
                child: Opacity(
                  opacity: _fadeIn.value,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // DNA icon
                      const Icon(
                        Icons.biotech,
                        size: 48,
                        color: AppColors.accent,
                      ),

                      const SizedBox(height: 16),

                      // Score number with spring scale
                      Transform.scale(
                        scale: _scoreScale.value,
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppColors.accent.withValues(alpha: 0.3),
                                AppColors.accent.withValues(alpha: 0.0),
                              ],
                            ),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${_scoreCount.value}',
                                  style: TextStyle(
                                    fontSize: 56,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -2,
                                    color: isDark
                                        ? AppColors.darkText
                                        : AppColors.lightText,
                                    shadows: [
                                      Shadow(
                                        color: AppColors.accent.withValues(
                                          alpha: 0.6,
                                        ),
                                        blurRadius: 20,
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  '/100',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey[500],
                                    letterSpacing: -0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Title
                      Transform.translate(
                        offset: Offset(0, _contentSlide.value),
                        child: Opacity(
                          opacity: _contentFade.value,
                          child: Text(
                            widget.reward.title,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: isDark
                                  ? AppColors.darkText
                                  : AppColors.lightText,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Message
                      Transform.translate(
                        offset: Offset(0, _contentSlide.value * 1.2),
                        child: Opacity(
                          opacity: _contentFade.value,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 48),
                            child: Text(
                              widget.reward.message,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: isDark
                                    ? Colors.grey[300]
                                    : Colors.grey[700],
                                height: 1.3,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Description
                      Transform.translate(
                        offset: Offset(0, _contentSlide.value * 1.4),
                        child: Opacity(
                          opacity: _contentFade.value,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 48),
                            child: Text(
                              widget.reward.description,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[500],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // XP reward
                      if (widget.reward.xpReward > 0) ...[
                        const SizedBox(height: 14),
                        Transform.translate(
                          offset: Offset(0, _contentSlide.value * 1.5),
                          child: Opacity(
                            opacity: _contentFade.value,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFFFFD93D,
                                ).withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '+${widget.reward.xpReward} XP',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFFFFD93D),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],

                      const SizedBox(height: 20),

                      // Share button
                      Transform.translate(
                        offset: Offset(0, _contentSlide.value * 1.6),
                        child: Opacity(
                          opacity: _contentFade.value,
                          child: GestureDetector(
                            onTap: _shareProgress,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                gradient: AppColors.accentGradient,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Text(
                                'Share progresul',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _RisingParticle {
  final double startX;
  final double startY;
  final double size;
  final Color color;
  final double driftX;
  final double speed;
  final double delay;
  final double rotation;
  final double rotationSpeed;

  _RisingParticle({
    required this.startX,
    required this.startY,
    required this.size,
    required this.color,
    required this.driftX,
    required this.speed,
    required this.delay,
    required this.rotation,
    required this.rotationSpeed,
  });
}

class _RisingParticlePainter extends CustomPainter {
  final double progress;
  final List<_RisingParticle> particles;
  final double opacity;

  _RisingParticlePainter({
    required this.progress,
    required this.particles,
    required this.opacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (opacity <= 0) return;

    for (final p in particles) {
      // Apply per-particle delay
      final t = (progress - p.delay).clamp(0.0, 1.0);
      if (t <= 0) continue;

      // Fade out in the last 30%
      final particleOpacity = t < 0.7
          ? opacity
          : opacity * ((1.0 - t) / 0.3).clamp(0.0, 1.0);
      if (particleOpacity <= 0) continue;

      final currentX = (p.startX + p.driftX * t) * size.width;
      final currentY = (p.startY + p.speed * t) * size.height;

      if (currentY < 0 || currentX < 0 || currentX > size.width) {
        continue;
      }

      final paint = Paint()
        ..color = p.color.withValues(alpha: particleOpacity * 0.8)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(currentX, currentY);
      canvas.rotate(p.rotation + p.rotationSpeed * t);

      if (p.size > 5) {
        _drawStar(canvas, p.size, paint);
      } else {
        canvas.drawCircle(Offset.zero, p.size / 2, paint);
      }

      canvas.restore();
    }
  }

  void _drawStar(Canvas canvas, double size, Paint paint) {
    final path = Path();
    const points = 4;
    final outerRadius = size / 2;
    final innerRadius = size / 4;

    for (int i = 0; i < points * 2; i++) {
      final angle = (i * pi / points) - pi / 2;
      final radius = i.isEven ? outerRadius : innerRadius;
      final x = radius * cos(angle);
      final y = radius * sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_RisingParticlePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.opacity != opacity;
  }
}
