import 'dart:math';
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/haptics.dart';
import '../services/variable_rewards_service.dart';

class MysteryBadgeOverlay extends StatefulWidget {
  final VariableReward reward;
  final VoidCallback? onDismiss;

  const MysteryBadgeOverlay({super.key, required this.reward, this.onDismiss});

  @override
  State<MysteryBadgeOverlay> createState() => _MysteryBadgeOverlayState();
}

class _MysteryBadgeOverlayState extends State<MysteryBadgeOverlay>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _badgeController;
  late AnimationController _particleController;
  late AnimationController _xpController;
  late Animation<double> _fadeIn;
  late Animation<double> _badgeScale;
  late Animation<double> _titleSlide;
  late Animation<double> _xpFade;
  late Animation<double> _xpSlide;
  late List<_BadgeParticle> _particles;
  final _random = Random();

  static const _particleCount = 30;

  @override
  void initState() {
    super.initState();
    Haptics.heavy();

    // Fade in background
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _fadeIn = CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);

    // Badge scale with elastic bounce
    _badgeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _badgeScale = CurvedAnimation(
      parent: _badgeController,
      curve: Curves.elasticOut,
    );

    // Title slides up
    _titleSlide = Tween<double>(begin: 40.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _badgeController,
        curve: const Interval(0.2, 0.8, curve: Curves.easeOut),
      ),
    );

    // XP animated entrance
    _xpController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _xpFade = CurvedAnimation(parent: _xpController, curve: Curves.easeIn);
    _xpSlide = Tween<double>(
      begin: 20.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _xpController, curve: Curves.easeOut));

    // Particles
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );
    _particles = List.generate(_particleCount, (_) => _generateParticle());

    // Start animations in sequence
    _fadeController.forward().then((_) {
      _badgeController.forward();
      _particleController.forward();
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) _xpController.forward();
      });
    });

    // Auto-dismiss after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) _dismiss();
    });
  }

  _BadgeParticle _generateParticle() {
    const colors = [
      AppColors.accent,
      AppColors.accentLight,
      AppColors.goldenYellow,
      AppColors.lavender,
      AppColors.skyBlue,
    ];
    return _BadgeParticle(
      startX: 0.3 + _random.nextDouble() * 0.4,
      startY: 0.4 + _random.nextDouble() * 0.2,
      size: 3 + _random.nextDouble() * 5,
      color: colors[_random.nextInt(colors.length)],
      driftX: (_random.nextDouble() - 0.5) * 0.6,
      driftY: -0.2 - _random.nextDouble() * 0.5,
      rotation: _random.nextDouble() * 2 * pi,
      rotationSpeed: (_random.nextDouble() - 0.5) * 8,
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
    _badgeController.dispose();
    _particleController.dispose();
    _xpController.dispose();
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
          _badgeController,
          _particleController,
          _xpController,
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

              // Accent particles
              Positioned.fill(
                child: CustomPaint(
                  painter: _BadgeParticlePainter(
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
                      // Badge emoji with elastic scale
                      Transform.scale(
                        scale: _badgeScale.value,
                        child: Container(
                          width: 130,
                          height: 130,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppColors.accent.withValues(alpha: 0.35),
                                AppColors.accent.withValues(alpha: 0.0),
                              ],
                            ),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.workspace_premium,
                              size: 72,
                              color: AppColors.accent,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Title: "Badge Nou Deblocat!"
                      Transform.translate(
                        offset: Offset(0, _titleSlide.value),
                        child: Opacity(
                          opacity: _badgeController.value.clamp(0.0, 1.0),
                          child: Text(
                            widget.reward.title,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                              color: isDark
                                  ? AppColors.darkText
                                  : AppColors.lightText,
                              shadows: [
                                Shadow(
                                  color: AppColors.accent.withValues(
                                    alpha: 0.5,
                                  ),
                                  blurRadius: 16,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Badge name
                      Transform.translate(
                        offset: Offset(0, _titleSlide.value * 1.2),
                        child: Opacity(
                          opacity: (_badgeController.value * 1.5 - 0.3).clamp(
                            0.0,
                            1.0,
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              gradient: AppColors.accentGradient,
                            ),
                            child: Text(
                              widget.reward.message,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                letterSpacing: -0.3,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Description
                      Transform.translate(
                        offset: Offset(0, _titleSlide.value * 1.4),
                        child: Opacity(
                          opacity: (_badgeController.value * 1.5 - 0.5).clamp(
                            0.0,
                            1.0,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 48),
                            child: Text(
                              widget.reward.description,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: isDark
                                    ? Colors.grey[400]
                                    : Colors.grey[600],
                                height: 1.3,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // XP reward
                      if (widget.reward.xpReward > 0) ...[
                        const SizedBox(height: 16),
                        Transform.translate(
                          offset: Offset(0, _xpSlide.value),
                          child: Opacity(
                            opacity: _xpFade.value,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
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
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFFFFD93D),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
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

class _BadgeParticle {
  final double startX;
  final double startY;
  final double size;
  final Color color;
  final double driftX;
  final double driftY;
  final double rotation;
  final double rotationSpeed;

  _BadgeParticle({
    required this.startX,
    required this.startY,
    required this.size,
    required this.color,
    required this.driftX,
    required this.driftY,
    required this.rotation,
    required this.rotationSpeed,
  });
}

class _BadgeParticlePainter extends CustomPainter {
  final double progress;
  final List<_BadgeParticle> particles;
  final double opacity;

  _BadgeParticlePainter({
    required this.progress,
    required this.particles,
    required this.opacity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (opacity <= 0) return;

    for (final p in particles) {
      final t = progress;
      // Fade out in the last 30%
      final particleOpacity = t < 0.7
          ? opacity
          : opacity * ((1.0 - t) / 0.3).clamp(0.0, 1.0);
      if (particleOpacity <= 0) continue;

      final currentX = (p.startX + p.driftX * t) * size.width;
      final currentY = (p.startY + p.driftY * t) * size.height;

      if (currentX < 0 ||
          currentX > size.width ||
          currentY < 0 ||
          currentY > size.height) {
        continue;
      }

      final paint = Paint()
        ..color = p.color.withValues(alpha: particleOpacity * 0.85)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(currentX, currentY);
      canvas.rotate(p.rotation + p.rotationSpeed * t);

      // Draw small star or circle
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
  bool shouldRepaint(_BadgeParticlePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.opacity != opacity;
  }
}
