import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

class _SetRowState extends ConsumerState<SetRow> {
  late TextEditingController _weightController;
  late TextEditingController _repsController;
  late TextEditingController _durationController;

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
  }

  @override
  void didUpdateWidget(covariant SetRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Only update controllers if the set data changed externally and fields
    // are not currently focused.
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
  }

  @override
  void dispose() {
    _weightController.dispose();
    _repsController.dispose();
    _durationController.dispose();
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
    // The active set is the first non-completed set in the exercise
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

    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: isCompleted
            ? const Color(0xFF464B65).withValues(alpha: 0.06)
            : Colors.transparent,
        border: isActive
            ? const Border(
                left: BorderSide(
                  color: Color(0xFF464B65),
                  width: 2,
                ),
              )
            : null,
      ),
      child: Row(
        children: [
          // Set number badge
          _buildSetBadge(isCompleted, isActive),
          const SizedBox(width: 12),
          if (!widget.isCardio) ...[
            // Weight input
            _buildWeightInput(isCompleted),
            const SizedBox(width: 12),
            // Reps input
            _buildRepsInput(isCompleted),
          ] else ...[
            // Duration display
            _buildDurationInput(isCompleted),
          ],
          const Spacer(),
          // Check button
          _buildCheckButton(isCompleted, isActive),
        ],
      ),
    );
  }

  Widget _buildSetBadge(bool isCompleted, bool isActive) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCompleted ? const Color(0xFF1E2640) : Colors.transparent,
      ),
      alignment: Alignment.center,
      child: Text(
        '${widget.setData.setNumber}',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: isCompleted
              ? const Color(0xFF464B65)
              : const Color(0xFF888888),
        ),
      ),
    );
  }

  Widget _buildWeightInput(bool isCompleted) {
    return Container(
      width: 64,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D24),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextFormField(
        controller: _weightController,
        enabled: !isCompleted,
        textAlign: TextAlign.center,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
        ],
        style: TextStyle(
          fontSize: 14,
          color: isCompleted
              ? const Color(0xFF888888)
              : Colors.white,
          fontWeight: FontWeight.w500,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          isDense: true,
        ),
        onChanged: (value) {
          final kg = double.tryParse(value);
          ref.read(workoutProvider.notifier).updateSet(
                widget.exerciseIndex,
                widget.setIndex,
                kg: kg,
              );
        },
      ),
    );
  }

  Widget _buildRepsInput(bool isCompleted) {
    return Container(
      width: 52,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D24),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextFormField(
        controller: _repsController,
        enabled: !isCompleted,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
        ],
        style: TextStyle(
          fontSize: 14,
          color: isCompleted
              ? const Color(0xFF888888)
              : Colors.white,
          fontWeight: FontWeight.w500,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          isDense: true,
        ),
        onChanged: (value) {
          final reps = int.tryParse(value);
          ref.read(workoutProvider.notifier).updateSet(
                widget.exerciseIndex,
                widget.setIndex,
                reps: reps,
              );
        },
      ),
    );
  }

  Widget _buildDurationInput(bool isCompleted) {
    return Container(
      width: 100,
      height: 34,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D24),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            _formatDuration(widget.setData.durationSeconds),
            style: TextStyle(
              fontSize: 14,
              color: isCompleted
                  ? const Color(0xFF888888)
                  : Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Text(
            'MIN',
            style: TextStyle(
              fontSize: 8,
              color: Color(0xFF666666),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckButton(bool isCompleted, bool isActive) {
    return GestureDetector(
      onTap: isCompleted
          ? null
          : () {
              HapticFeedback.mediumImpact();

              // Read current values from text fields
              final kg = double.tryParse(_weightController.text);
              final reps = int.tryParse(_repsController.text);

              if (widget.isCardio) {
                ref.read(workoutProvider.notifier).completeSet(
                      widget.exerciseIndex,
                      widget.setIndex,
                      durationSeconds: widget.setData.durationSeconds,
                    );
              } else {
                ref.read(workoutProvider.notifier).completeSet(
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
          duration: const Duration(milliseconds: 200),
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted
                ? const Color(0xFF464B65)
                : Colors.transparent,
            border: Border.all(
              color: isCompleted
                  ? const Color(0xFF464B65)
                  : isActive
                      ? const Color(0xFF464B65)
                      : const Color(0xFF333333),
              width: isCompleted ? 0 : 2,
            ),
          ),
          child: isCompleted
              ? const Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 18,
                )
              : null,
        ),
      ),
    );
  }
}
