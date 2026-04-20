import 'dart:math';
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class CelebrationOverlay extends StatefulWidget {
  final VoidCallback? onComplete;

  const CelebrationOverlay({super.key, this.onComplete});

  @override
  State<CelebrationOverlay> createState() => _CelebrationOverlayState();
}

class _CelebrationOverlayState extends State<CelebrationOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Particle> _particles;
  final _random = Random();

  static const _particleCount = 50;
  static const _colors = [
    AppColors.accent,
    AppColors.accentLight,
    AppColors.healthGreen,
    AppColors.mintGreen,
    AppColors.goldenYellow,
    AppColors.lavender,
    AppColors.skyBlue,
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );
    _particles = List.generate(_particleCount, (_) => _generateParticle());
    _controller.forward();
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onComplete?.call();
      }
    });
  }

  _Particle _generateParticle() {
    return _Particle(
      x: _random.nextDouble(),
      y: -0.05 - _random.nextDouble() * 0.15,
      size: 4 + _random.nextDouble() * 8,
      color: _colors[_random.nextInt(_colors.length)],
      velocityX: (_random.nextDouble() - 0.5) * 0.4,
      velocityY: 0.5 + _random.nextDouble() * 0.8,
      isStar: _random.nextBool(),
      rotation: _random.nextDouble() * 2 * pi,
      rotationSpeed: (_random.nextDouble() - 0.5) * 6,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            size: Size.infinite,
            painter: _CelebrationPainter(
              progress: _controller.value,
              particles: _particles,
            ),
          );
        },
      ),
    );
  }
}

class _Particle {
  final double x;
  final double y;
  final double size;
  final Color color;
  final double velocityX;
  final double velocityY;
  final bool isStar;
  final double rotation;
  final double rotationSpeed;

  _Particle({
    required this.x,
    required this.y,
    required this.size,
    required this.color,
    required this.velocityX,
    required this.velocityY,
    required this.isStar,
    required this.rotation,
    required this.rotationSpeed,
  });
}

class _CelebrationPainter extends CustomPainter {
  final double progress;
  final List<_Particle> particles;

  _CelebrationPainter({required this.progress, required this.particles});

  @override
  void paint(Canvas canvas, Size size) {
    for (final particle in particles) {
      final t = progress;
      // Fade out in the last 40% of the animation
      final opacity = t < 0.6 ? 1.0 : (1.0 - ((t - 0.6) / 0.4)).clamp(0.0, 1.0);
      if (opacity <= 0) continue;

      final currentX = (particle.x + particle.velocityX * t) * size.width;
      // Add gravity acceleration for natural confetti fall
      final currentY =
          (particle.y + particle.velocityY * t + 0.3 * t * t) * size.height;
      final currentSize = particle.size * (1.0 - t * 0.2);

      final paint = Paint()
        ..color = particle.color.withValues(alpha: opacity * 0.85)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(currentX, currentY);
      canvas.rotate(particle.rotation + particle.rotationSpeed * t);

      if (particle.isStar) {
        _drawStar(canvas, currentSize, paint);
      } else if (currentSize > 7) {
        // Rectangle confetti piece
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: currentSize,
              height: currentSize * 0.4,
            ),
            const Radius.circular(1),
          ),
          paint,
        );
      } else {
        canvas.drawCircle(Offset.zero, currentSize / 2, paint);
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
  bool shouldRepaint(_CelebrationPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
