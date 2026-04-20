import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import '../providers/workout_provider.dart';
import 'set_row.dart';

class ExerciseCard extends ConsumerStatefulWidget {
  final ExerciseData exerciseData;
  final int exerciseIndex;
  final ScrollController? scrollController;

  const ExerciseCard({
    super.key,
    required this.exerciseData,
    required this.exerciseIndex,
    this.scrollController,
  });

  @override
  ConsumerState<ExerciseCard> createState() => _ExerciseCardState();
}

class _ExerciseCardState extends ConsumerState<ExerciseCard> {
  static IconData _equipmentIcon(String equipment) {
    return switch (equipment) {
      'machine' => Icons.precision_manufacturing_rounded,
      'dumbbell' => Icons.fitness_center,
      'barbell' => Icons.fitness_center,
      'cable' => Icons.settings_input_component_rounded,
      'bodyweight' => Icons.self_improvement_rounded,
      'cardio' => Icons.directions_run_rounded,
      _ => Icons.fitness_center,
    };
  }

  String _localizedName(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    if (locale == 'ro') return widget.exerciseData.template.name;
    return widget.exerciseData.template.nameEn;
  }

  String _localizedMuscleGroup(AppLocalizations l10n) {
    return switch (widget.exerciseData.template.muscleGroup) {
      'Piept' => l10n.workoutChest,
      'Spate' => l10n.workoutBack,
      'Picioare' => l10n.workoutLegs,
      'Umeri' => l10n.workoutShoulders,
      'Brațe' || 'Brate' => l10n.workoutArms,
      'Full Body' => l10n.workoutFullBody,
      'Cardio' => l10n.workoutCardio,
      _ => widget.exerciseData.template.muscleGroup,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final exerciseData = widget.exerciseData;
    final template = exerciseData.template;
    final isCardio = template.isCardio;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF111318) : AppColors.lightCard;
    final fieldColor = isDark ? const Color(0xFF1A1D24) : AppColors.lightSurface;
    final primaryText = isDark ? Colors.white : AppColors.lightText;
    final secondaryText = isDark ? const Color(0xFF888888) : AppColors.lightTextSecondary;
    final tertiaryText = isDark ? const Color(0xFF666666) : AppColors.lightTextTertiary;
    final dividerColor = isDark ? const Color(0xFF1A1D24) : AppColors.lightDivider;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              // Equipment icon
              Container(
                width: 32,
                height: 32,
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9),
                  color: fieldColor,
                ),
                alignment: Alignment.center,
                child: Icon(
                  _equipmentIcon(template.equipment),
                  size: 16,
                  color: const Color(0xFF464B65),
                ),
              ),
              Expanded(
                child: Text(
                  _localizedName(context),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: primaryText,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Muscle tag
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E2640)
                      : AppColors.accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _localizedMuscleGroup(l10n),
                  style: TextStyle(
                    fontSize: 10,
                    color: isDark
                        ? const Color(0xFF6B7AAA)
                        : AppColors.accent,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              // Options menu
              PopupMenuButton<String>(
                icon: Icon(
                  Icons.more_horiz_rounded,
                  color: secondaryText,
                  size: 20,
                ),
                color: isDark ? const Color(0xFF1E2128) : AppColors.lightCard,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 160),
                onSelected: (value) => _handleMenuAction(value),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'notes',
                    child: Text(
                      isRo ? 'Note exercițiu' : 'Exercise notes',
                      style: TextStyle(color: primaryText, fontSize: 14),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'replace',
                    child: Text(
                      isRo ? 'Înlocuiește' : 'Replace',
                      style: TextStyle(color: primaryText, fontSize: 14),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'remove_last_set',
                    child: Text(
                      isRo ? 'Șterge ultimul set' : 'Remove last set',
                      style: const TextStyle(
                        color: Color(0xFFCC6666),
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Column headers
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                SizedBox(
                  width: 28,
                  child: Text(
                    l10n.workoutSetLabel,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      color: tertiaryText,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                if (!isCardio) ...[
                  SizedBox(
                    width: 64,
                    child: Text(
                      l10n.workoutKgLabel,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF666666),
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 52,
                    child: Text(
                      l10n.workoutRepLabel,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: tertiaryText,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ] else ...[
                  SizedBox(
                    width: 100,
                    child: Text(
                      l10n.workoutDurationLabel,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        color: tertiaryText,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
                const Spacer(),
                SizedBox(
                  width: 36,
                  child: Icon(
                    Icons.check_rounded,
                    size: 14,
                    color: tertiaryText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          // Set rows
          ...List.generate(exerciseData.sets.length, (setIndex) {
            return SetRow(
              setData: exerciseData.sets[setIndex],
              exerciseIndex: widget.exerciseIndex,
              setIndex: setIndex,
              isCardio: isCardio,
              allSets: exerciseData.sets,
            );
          }),
          // Divider
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Divider(
              height: 1,
              thickness: 1,
              color: dividerColor,
            ),
          ),
          // Add set button
          Center(
            child: TextButton(
              onPressed: () {
                ref
                    .read(workoutProvider.notifier)
                    .addSet(widget.exerciseIndex);
                // Scroll down after adding set
                final sc = widget.scrollController;
                if (sc != null && sc.hasClients) {
                  Future.delayed(const Duration(milliseconds: 100), () {
                    if (sc.hasClients) {
                      sc.animateTo(
                        sc.position.maxScrollExtent,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                      );
                    }
                  });
                }
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
              ),
              child: Text(
                '+ ${AppLocalizations.of(context).workoutAddSet}',
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF464B65),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleMenuAction(String action) {
    switch (action) {
      case 'remove_last_set':
        final sets = widget.exerciseData.sets;
        if (sets.isNotEmpty) {
          // Find last non-completed set from the end
          for (int i = sets.length - 1; i >= 0; i--) {
            if (!sets[i].isCompleted) {
              ref
                  .read(workoutProvider.notifier)
                  .removeSet(widget.exerciseIndex, i);
              break;
            }
          }
        }
        break;
      case 'notes':
        // Show notes dialog
        _showNotesDialog();
        break;
      case 'replace':
        // Replace exercise - handled by parent
        break;
    }
  }

  void _showNotesDialog() {
    final notes = widget.exerciseData.template.notes;
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E2128),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          widget.exerciseData.template.name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          notes ?? (isRo ? 'Nicio notă disponibilă.' : 'No notes available.'),
          style: const TextStyle(
            color: Color(0xFF888888),
            fontSize: 14,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text(
              'OK',
              style: TextStyle(color: Color(0xFF464B65)),
            ),
          ),
        ],
      ),
    );
  }
}
