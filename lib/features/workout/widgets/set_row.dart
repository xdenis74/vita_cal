import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import '../providers/workout_provider.dart';

class SetRow extends ConsumerStatefulWidget {
  final SetData setData;
  final int exerciseIndex;
  final int setIndex;
  final bool isCardio;
  final List<SetData> allSets;

  const SetRow({
    super.key,
    required this.setData,
    required this.exerciseIndex,
    required this.setIndex,
    required this.isCardio,
    required this.allSets,
  });

  @override
  ConsumerState<SetRow> createState() => _SetRowState();
}

class _SetRowState extends ConsumerState<SetRow>
    with SingleTickerProviderStateMixin {
  late TextEditingController _weightController;
  late TextEditingController _repsController;
  late TextEditingController _durationController;
  late AnimationController _completeController;
  late Animation<double> _completeScale;
  late Animation<Color?> _flashColor;
  bool _wasCompleted = false;

  @override
  void initState() {
    super.initState();
    _weightController = TextEditingController(
      text: widget.setData.weightKg != null
          ? _formatWeight(widget.setData.weightKg!)
          : '',
    );
    _repsController = TextEditingController(
      text: widget.setData.reps?.toString() ?? '',
    );
    _durationController = TextEditingController(
      text: _formatDuration(widget.setData.durationSeconds),
    );

    _completeController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _completeScale =
        TweenSequence<double>([
          TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.03), weight: 40),
          TweenSequenceItem(tween: Tween(begin: 1.03, end: 1.0), weight: 60),
        ]).animate(
          CurvedAnimation(
            parent: _completeController,
            curve: Curves.easeOutCubic,
          ),
        );
    _flashColor =
        ColorTween(
          begin: Colors.transparent,
          end: const Color(0xFF464B65).withValues(alpha: 0.15),
        ).animate(
          CurvedAnimation(parent: _completeController, curve: Curves.easeOut),
        );

    _wasCompleted = widget.setData.isCompleted;
  }

  @override
  void didUpdateWidget(covariant SetRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.setData.weightKg != widget.setData.weightKg) {
      final newText = widget.setData.weightKg != null
          ? _formatWeight(widget.setData.weightKg!)
          : '';
      if (_weightController.text != newText) {
        _weightController.text = newText;
      }
    }
    if (oldWidget.setData.reps != widget.setData.reps) {
      final newText = widget.setData.reps?.toString() ?? '';
      if (_repsController.text != newText) {
        _repsController.text = newText;
      }
    }
    if (oldWidget.setData.durationSeconds != widget.setData.durationSeconds) {
      final newText = _formatDuration(widget.setData.durationSeconds);
      if (_durationController.text != newText) {
        _durationController.text = newText;
      }
    }

    // Trigger completion animation
    if (!_wasCompleted && widget.setData.isCompleted) {
      _completeController.forward(from: 0);
    }
    _wasCompleted = widget.setData.isCompleted;
  }

  @override
  void dispose() {
    _weightController.dispose();
    _repsController.dispose();
    _durationController.dispose();
    _completeController.dispose();
    super.dispose();
  }

  String _formatWeight(double weight) {
    return weight == weight.roundToDouble()
        ? weight.toInt().toString()
        : weight.toStringAsFixed(1);
  }

  String _formatDuration(int? seconds) {
    if (seconds == null || seconds == 0) return '0:00';
    final mins = seconds ~/ 60;
    final secs = seconds % 60;
    return '$mins:${secs.toString().padLeft(2, '0')}';
  }

  bool get _isActive {
    for (int i = 0; i < widget.allSets.length; i++) {
      if (!widget.allSets[i].isCompleted) {
        return i == widget.setIndex;
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final setData = widget.setData;
    final isCompleted = setData.isCompleted;
    final isActive = _isActive;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fieldColor = isDark
        ? const Color(0xFF1A1D24)
        : AppColors.lightSurface;
    final primaryText = isDark ? Colors.white : AppColors.lightText;
    final secondaryText = isDark
        ? const Color(0xFF888888)
        : AppColors.lightTextSecondary;
    final tertiaryText = isDark
        ? const Color(0xFF666666)
        : AppColors.lightTextTertiary;
    final disabledText = isDark
        ? const Color(0xFF888888)
        : AppColors.lightTextTertiary;
    final borderInactive = isDark
        ? const Color(0xFF333333)
        : AppColors.lightDivider;

    return AnimatedBuilder(
      animation: _completeController,
      builder: (context, child) {
        return Transform.scale(
          scale: _completeScale.value,
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: _completeController.isAnimating
                  ? _flashColor.value
                  : isCompleted
                  ? const Color(0xFF464B65).withValues(alpha: 0.06)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: isActive && !isCompleted
                  ? const Border(
                      left: BorderSide(color: Color(0xFF464B65), width: 2),
                    )
                  : null,
            ),
            child: child,
          ),
        );
      },
      child: Row(
        children: [
          _buildSetBadge(isCompleted, isActive, secondaryText),
          const SizedBox(width: 12),
          if (!widget.isCardio) ...[
            _buildWeightInput(
              isCompleted,
              fieldColor,
              primaryText,
              disabledText,
            ),
            const SizedBox(width: 12),
            _buildRepsInput(isCompleted, fieldColor, primaryText, disabledText),
          ] else ...[
            _buildDurationInput(
              isCompleted,
              fieldColor,
              primaryText,
              disabledText,
              tertiaryText,
            ),
          ],
          const Spacer(),
          _buildCheckButton(isCompleted, isActive, borderInactive),
        ],
      ),
    );
  }

  Widget _buildSetBadge(bool isCompleted, bool isActive, Color inactiveText) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCompleted
            ? const Color(0xFF464B65).withValues(alpha: 0.2)
            : isActive
            ? const Color(0xFF464B65).withValues(alpha: 0.12)
            : Colors.transparent,
      ),
      alignment: Alignment.center,
      child: Text(
        '${widget.setData.setNumber}',
        style: GoogleFonts.instrumentSerif(
          fontSize: 15,
          color: isCompleted || isActive
              ? const Color(0xFF464B65)
              : inactiveText,
          height: 1.0,
        ),
      ),
    );
  }

  Widget _buildWeightInput(
    bool isCompleted,
    Color fieldColor,
    Color primaryText,
    Color disabledText,
  ) {
    return Container(
      width: 64,
      height: 34,
      decoration: BoxDecoration(
        color: fieldColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextFormField(
        controller: _weightController,
        enabled: !isCompleted,
        textAlign: TextAlign.center,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d.]'))],
        style: TextStyle(
          fontSize: 14,
          color: isCompleted ? disabledText : primaryText,
          fontWeight: FontWeight.w500,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          isDense: true,
        ),
        onChanged: (value) {
          final kg = double.tryParse(value);
          ref
              .read(workoutProvider.notifier)
              .updateSet(widget.exerciseIndex, widget.setIndex, kg: kg);
        },
      ),
    );
  }

  Widget _buildRepsInput(
    bool isCompleted,
    Color fieldColor,
    Color primaryText,
    Color disabledText,
  ) {
    return Container(
      width: 52,
      height: 34,
      decoration: BoxDecoration(
        color: fieldColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextFormField(
        controller: _repsController,
        enabled: !isCompleted,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: TextStyle(
          fontSize: 14,
          color: isCompleted ? disabledText : primaryText,
          fontWeight: FontWeight.w500,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          isDense: true,
        ),
        onChanged: (value) {
          final reps = int.tryParse(value);
          ref
              .read(workoutProvider.notifier)
              .updateSet(widget.exerciseIndex, widget.setIndex, reps: reps);
        },
      ),
    );
  }

  Widget _buildDurationInput(
    bool isCompleted,
    Color fieldColor,
    Color primaryText,
    Color disabledText,
    Color tertiaryText,
  ) {
    return Container(
      width: 100,
      height: 34,
      decoration: BoxDecoration(
        color: fieldColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _formatDuration(widget.setData.durationSeconds),
            style: TextStyle(
              fontSize: 14,
              color: isCompleted ? disabledText : primaryText,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            'MIN',
            style: TextStyle(
              fontSize: 8,
              color: tertiaryText,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckButton(
    bool isCompleted,
    bool isActive,
    Color borderInactive,
  ) {
    return GestureDetector(
      onTap: isCompleted
          ? null
          : () {
              HapticFeedback.mediumImpact();

              final kg = double.tryParse(_weightController.text);
              final reps = int.tryParse(_repsController.text);

              if (widget.isCardio) {
                ref
                    .read(workoutProvider.notifier)
                    .completeSet(
                      widget.exerciseIndex,
                      widget.setIndex,
                      durationSeconds: widget.setData.durationSeconds,
                    );
              } else {
                ref
                    .read(workoutProvider.notifier)
                    .completeSet(
                      widget.exerciseIndex,
                      widget.setIndex,
                      kg: kg,
                      reps: reps,
                    );
              }
            },
      child: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted ? const Color(0xFF464B65) : Colors.transparent,
            border: Border.all(
              color: isCompleted
                  ? const Color(0xFF464B65)
                  : isActive
                  ? const Color(0xFF464B65)
                  : borderInactive,
              width: isCompleted ? 0 : 2,
            ),
            boxShadow: isCompleted
                ? [
                    BoxShadow(
                      color: const Color(0xFF464B65).withValues(alpha: 0.3),
                      blurRadius: 6,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          child: isCompleted
              ? const Icon(Icons.check_rounded, color: Colors.white, size: 18)
              : null,
        ),
      ),
    );
  }
}
