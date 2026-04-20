import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/pastel_palette.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class WaterTracker extends StatefulWidget {
  final int glasses;
  final int target;
  final ValueChanged<int> onChanged;

  const WaterTracker({
    super.key,
    required this.glasses,
    this.target = 8,
    required this.onChanged,
  });

  @override
  State<WaterTracker> createState() => _WaterTrackerState();
}

class _WaterTrackerState extends State<WaterTracker>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;
  bool _prevGoalReached = false;

  bool get _goalReached => widget.glasses >= widget.target;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _glowAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _glowController, curve: Curves.easeOut),
    );
    _prevGoalReached = _goalReached;
  }

  @override
  void didUpdateWidget(WaterTracker oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nowReached = widget.glasses >= widget.target;
    if (nowReached && !_prevGoalReached) {
      Haptics.success();
      _glowController.forward(from: 0);
    }
    _prevGoalReached = nowReached;
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = PastelPalette.of(context);
    final waterColor = p.sky.deep;
    final waterTint = p.sky.base;

    return AnimatedBuilder(
      animation: _glowAnimation,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: p.card,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: p.line2),
            boxShadow: [
              if (!p.isDark) ...[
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
              if (_glowAnimation.value > 0)
                BoxShadow(
                  color: waterColor.withValues(alpha: 0.22 * _glowAnimation.value),
                  blurRadius: 20 * _glowAnimation.value,
                  spreadRadius: 2 * _glowAnimation.value,
                ),
            ],
          ),
          child: child,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: waterTint,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Icon(Icons.water_drop_rounded, size: 16, color: waterColor),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppLocalizations.of(context).waterTitle,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: p.ink3,
                        letterSpacing: -0.1,
                      ),
                    ),
                    Text(
                      '${widget.glasses} / ${widget.target}',
                      style: GoogleFonts.instrumentSerif(
                        fontSize: 22,
                        color: p.ink1,
                        height: 1.1,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),
              if (_goalReached)
                Icon(
                  Icons.check_circle_rounded,
                  size: 20,
                  color: p.mint.deep,
                ),
            ],
          ),
          const SizedBox(height: 14),
          // Glass indicators — pastel sky
          Row(
            children: List.generate(widget.target.clamp(1, 20), (index) {
              final isFilled = index < widget.glasses;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    Haptics.light();
                    if (index < widget.glasses) {
                      widget.onChanged(index);
                    } else {
                      widget.onChanged(index + 1);
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: index < widget.target - 1 ? 5 : 0,
                    ),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(
                        begin: 0,
                        end: isFilled ? 1.0 : 0.0,
                      ),
                      duration: Duration(
                        milliseconds: 400 + (index * 50),
                      ),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) {
                        return Container(
                          height: 28,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Color.lerp(
                              waterTint.withValues(alpha: 0.5),
                              waterColor,
                              value,
                            ),
                          ),
                          child: value > 0.5
                              ? Center(
                                  child: Icon(
                                    Icons.water_drop_rounded,
                                    size: 12,
                                    color:
                                        Colors.white.withValues(alpha: value),
                                  ),
                                )
                              : null,
                        );
                      },
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
