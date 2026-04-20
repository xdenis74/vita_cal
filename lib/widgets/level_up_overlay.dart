import 'dart:math';
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/gamification.dart';

class LevelUpOverlay extends StatefulWidget {
  final LevelTier newLevel;
  final VoidCallback? onDismiss;

  const LevelUpOverlay({super.key, required this.newLevel, this.onDismiss});

  @override
  State<LevelUpOverlay> createState() => _LevelUpOverlayState();
}

class _LevelUpOverlayState extends State<LevelUpOverlay>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _particleController;
  late Animation<double> _fadeIn;
  late Animation<double> _iconScale;
  late Animation<double> _textSlide;
  late List<_ConfettiParticle> _particles;
  final _random = Random();

  static const _particleCount = 40;

  @override
  void initState() {
    super.initState();

    // Fade in the background
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeIn = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);

    // Scale bounce for the icon
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _iconScale = CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    );

    // Text slide up
    _textSlide = Tween<double>(begin: 30.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOut),
      ),
    );

    // Particles
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _particles = List.generate(_particleCount, (_) => _generateParticle());

    // Start animations in sequence
    _fadeController.forward().then((_) {
      _scaleController.forward();
      _particleController.forward();
    });

    // Auto-dismiss after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) _dismiss();
    });
  }

  _ConfettiParticle _generateParticle() {
    const colors = [
      AppColors.accent,
      AppColors.accentLight,
      AppColors.goldenYellow,
      AppColors.mintGreen,
      AppColors.lavender,
      AppColors.skyBlue,
      AppColors.peach,
    ];
    return _ConfettiParticle(
      startX: _random.nextDouble(),
      startY: -0.1 - _random.nextDouble() * 0.3,
      size: 4 + _random.nextDouble() * 8,
      color: colors[_random.nextInt(colors.length)],
      driftX: (_random.nextDouble() - 0.5) * 0.2,
      speed: 0.3 + _random.nextDouble() * 0.5,
      rotation: _random.nextDouble() * 2 * pi,
      rotationSpeed: (_random.nextDouble() - 0.5) * 6,
      shape: _random.nextInt(3), // 0=circle, 1=square, 2=star
    );
  }

  void _dismiss() {
    _fadeController.reverse().then((_) {
      if (mounted) widget.onDismiss?.call();
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _particleController.dispose();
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
          _scaleController,
          _particleController,
        ]),
        builder: (context, _) {
          return Stack(
            children: [
              // Dark overlay
              Positioned.fill(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.7 * _fadeIn.value),
                ),
              ),

              // Confetti particles
              Positioned.fill(
                child: CustomPaint(
                  painter: _ConfettiPainter(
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
                      // Glowing circle behind icon
                      Transform.scale(
                        scale: _iconScale.value,
                        child: Container(
                          width: 120,
                          height: 120,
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
                            child: Icon(
                              widget.newLevel.iconData,
                              size: 64,
                              color: AppColors.accent,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // "LEVEL UP!" text
                      Transform.translate(
                        offset: Offset(0, _textSlide.value),
                        child: Opacity(
                          opacity: _scaleController.value.clamp(0.0, 1.0),
                          child: Text(
                            'LEVEL UP!',
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 4,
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
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Level name
                      Transform.translate(
                        offset: Offset(0, _textSlide.value * 1.2),
                        child: Opacity(
                          opacity: (_scaleController.value * 1.5 - 0.5).clamp(
                            0.0,
                            1.0,
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: AppColors.accentGradient,
                            ),
                            child: Text(
                              widget.newLevel.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                letterSpacing: 2,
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

class _ConfettiParticle {
  final double startX;
  final double startY;
  final double size;
  final Color color;
  final double driftX;
  final double speed;
  final double rotation;
  final double rotationSpeed;
  final int shape; // 0=circle, 1=square, 2=star

  _ConfettiParticle({
    required this.startX,
    required this.startY,
    required this.size,
    required this.color,
    required this.driftX,
    required this.speed,
    required this.rotation,
    required this.rotationSpeed,
    required this.shape,
  });
}

class _ConfettiPainter extends CustomPainter {
  final double progress;
  final List<_ConfettiParticle> particles;
  final double opacity;

  _ConfettiPainter({
    required this.progress,
    required this.particles,
    required this.opacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (opacity <= 0) return;

    for (final p in particles) {
      final t = progress;
      // Fade out in the last 30% of the animation
      final particleOpacity = t < 0.7
          ? opacity
          : opacity * ((1.0 - t) / 0.3).clamp(0.0, 1.0);
      if (particleOpacity <= 0) continue;

      final currentX = (p.startX + p.driftX * t) * size.width;
      final currentY = (p.startY + p.speed * t) * size.height;

      // Skip particles that are off-screen
      if (currentY > size.height || currentX < 0 || currentX > size.width) {
        continue;
      }

      final paint = Paint()
        ..color = p.color.withValues(alpha: particleOpacity * 0.9)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(currentX, currentY);
      canvas.rotate(p.rotation + p.rotationSpeed * t);

      switch (p.shape) {
        case 0: // circle
          canvas.drawCircle(Offset.zero, p.size / 2, paint);
          break;
        case 1: // square
          canvas.drawRect(
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size,
              height: p.size * 0.6,
            ),
            paint,
          );
          break;
        case 2: // star
          _drawStar(canvas, p.size, paint);
          break;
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
  bool shouldRepaint(_ConfettiPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.opacity != opacity;
  }
}
