import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

import '../data/exercise_database.dart';
import '../models/exercise_template.dart';
import '../providers/workout_provider.dart';
import 'active_workout_screen.dart';

class CustomWorkoutScreen extends ConsumerStatefulWidget {
  const CustomWorkoutScreen({super.key});

  @override
  ConsumerState<CustomWorkoutScreen> createState() =>
      _CustomWorkoutScreenState();
}

class _CustomWorkoutScreenState extends ConsumerState<CustomWorkoutScreen> {
  final _nameController = TextEditingController();
  final Set<String> _selectedIds = {};
  String? _activeFilter;
  bool _isStarting = false;

  // All exercises from all categories (except custom)
  List<ExerciseTemplate> get _allExercises {
    return allCategories
        .where((c) => c.id != 'custom')
        .expand((c) => c.exercises)
        .toList();
  }

  List<ExerciseTemplate> get _filteredExercises {
    if (_activeFilter == null) return _allExercises;
    return _allExercises
        .where((e) => _mapToFilterId(e.muscleGroup) == _activeFilter)
        .toList();
  }

  String _mapToFilterId(String muscleGroup) {
    return switch (muscleGroup) {
      'Piept' => 'chest',
      'Spate' => 'back',
      'Picioare' => 'legs',
      'Umeri' => 'shoulders',
      'Brate' || 'Brațe' => 'arms',
      'Full Body' => 'fullBody',
      'Cardio' => 'cardio',
      _ => 'other',
    };
  }

  String _localizedFilter(String id, AppLocalizations l10n) {
    return switch (id) {
      'chest' => l10n.workoutChest,
      'back' => l10n.workoutBack,
      'legs' => l10n.workoutLegs,
      'shoulders' => l10n.workoutShoulders,
      'arms' => l10n.workoutArms,
      'fullBody' => l10n.workoutFullBody,
      'cardio' => l10n.workoutCardio,
      _ => id,
    };
  }

  Future<void> _startCustomWorkout() async {
    if (_selectedIds.isEmpty || _isStarting) return;
    setState(() => _isStarting = true);
    HapticFeedback.mediumImpact();

    final selectedExercises =
        _allExercises.where((e) => _selectedIds.contains(e.id)).toList();

    final name = _nameController.text.trim().isEmpty
        ? (Localizations.localeOf(context).languageCode == 'ro'
            ? 'Antrenament personalizat'
            : 'Custom Workout')
        : _nameController.text.trim();

    final customCategory = WorkoutCategory(
      id: 'custom_user',
      nameKey: 'custom',
      name: name,
      icon: Icons.star_rounded,
      accentColor: 0xFF464B65,
      exercises: selectedExercises,
      subtitleKey: '',
    );

    try {
      await ref
          .read(workoutProvider.notifier)
          .startWorkout(customCategory);
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, _, _) => const ActiveWorkoutScreen(),
            transitionsBuilder: (_, animation, _, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 300),
          ),
        );
      }
    } catch (_) {
      if (mounted) setState(() => _isStarting = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final exercises = _filteredExercises;
    final filterIds = ['chest', 'back', 'legs', 'shoulders', 'arms', 'fullBody', 'cardio'];

    return Scaffold(
      backgroundColor: const Color(0xFF0D0F13),
      body: Column(
        children: [
          // Header
          SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF1E2128),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(Icons.close, color: Colors.white, size: 18),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isRo ? 'Antrenament personalizat' : 'Custom Workout',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // Name input
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF111318),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFF1E2128)),
                      ),
                      child: TextField(
                        controller: _nameController,
                        style: const TextStyle(color: Colors.white, fontSize: 15),
                        decoration: InputDecoration(
                          hintText: isRo ? 'Nume antrenament (opțional)' : 'Workout name (optional)',
                          hintStyle: const TextStyle(color: Color(0xFF555555), fontSize: 15),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          prefixIcon: const Icon(Icons.edit_rounded, color: Color(0xFF464B65), size: 20),
                        ),
                      ),
                    ),
                  ),
                ),

                // Filter chips
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 38,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        _FilterChip(
                          label: isRo ? 'Toate' : 'All',
                          isActive: _activeFilter == null,
                          onTap: () => setState(() => _activeFilter = null),
                        ),
                        ...filterIds.map((id) => _FilterChip(
                              label: _localizedFilter(id, l10n),
                              isActive: _activeFilter == id,
                              onTap: () => setState(() =>
                                  _activeFilter = _activeFilter == id ? null : id),
                            )),
                      ],
                    ),
                  ),
                ),

                // Selected count
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Text(
                      isRo
                          ? '${_selectedIds.length} exerciții selectate'
                          : '${_selectedIds.length} exercises selected',
                      style: TextStyle(
                        fontSize: 13,
                        color: _selectedIds.isNotEmpty
                            ? const Color(0xFF464B65)
                            : const Color(0xFF666666),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),

                // Exercise list
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final exercise = exercises[index];
                      final isSelected = _selectedIds.contains(exercise.id);
                      final name = isRo ? exercise.name : exercise.nameEn;

                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() {
                            if (isSelected) {
                              _selectedIds.remove(exercise.id);
                            } else {
                              _selectedIds.add(exercise.id);
                            }
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF464B65).withValues(alpha: 0.1)
                                : const Color(0xFF111318),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF464B65).withValues(alpha: 0.4)
                                  : const Color(0xFF1A1D24),
                            ),
                          ),
                          child: Row(
                            children: [
                              // Check
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isSelected
                                      ? const Color(0xFF464B65)
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF464B65)
                                        : const Color(0xFF333333),
                                    width: 2,
                                  ),
                                ),
                                child: isSelected
                                    ? const Icon(Icons.check_rounded, color: Colors.white, size: 14)
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              // Info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      name,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: isSelected ? Colors.white : const Color(0xFFCCCCCC),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${exercise.defaultSets} sets · ${exercise.defaultRepsMin}-${exercise.defaultRepsMax} rep${exercise.suggestedWeightKg != null ? ' · ${exercise.suggestedWeightKg}kg' : ''}',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF666666),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Equipment tag
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1A1D24),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  exercise.equipment,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Color(0xFF666666),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    childCount: exercises.length,
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          ),

          // Bottom start button
          Container(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: MediaQuery.of(context).padding.bottom + 12,
              top: 12,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFF0D0F13),
              border: Border(
                top: BorderSide(color: Color(0xFF1A1D24)),
              ),
            ),
            child: GestureDetector(
              onTap: _selectedIds.isEmpty ? null : _startCustomWorkout,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: double.infinity,
                height: 52,
                decoration: BoxDecoration(
                  gradient: _selectedIds.isNotEmpty
                      ? const LinearGradient(
                          colors: [Color(0xFF464B65), Color(0xFF3A3F55)],
                        )
                      : null,
                  color: _selectedIds.isEmpty ? const Color(0xFF1E2128) : null,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: _isStarting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.play_arrow_rounded,
                            color: _selectedIds.isNotEmpty
                                ? Colors.white
                                : const Color(0xFF555555),
                            size: 22,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _selectedIds.isEmpty
                                ? (isRo ? 'Selectează exerciții' : 'Select exercises')
                                : (isRo
                                    ? 'Începe (${_selectedIds.length} exerciții)'
                                    : 'Start (${_selectedIds.length} exercises)'),
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: _selectedIds.isNotEmpty
                                  ? Colors.white
                                  : const Color(0xFF555555),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF464B65) : const Color(0xFF111318),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? const Color(0xFF464B65) : const Color(0xFF1E2128),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: isActive ? Colors.white : const Color(0xFF888888),
          ),
        ),
      ),
    );
  }
}
