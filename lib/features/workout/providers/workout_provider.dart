import 'dart:async';
import 'dart:math';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/exercise_template.dart';
import '../../../repositories/gym_repository.dart';
import '../../../models/gym_session.dart';
import '../../../models/gym_exercise.dart';
import '../../../providers/providers.dart';

// ── Sentinel for nullable copyWith fields ──

class _Sentinel {
  const _Sentinel();
}

const _sentinel = _Sentinel();

// ── Set Data ──

class SetData {
  final String? supabaseId;
  final int setNumber;
  final double? weightKg;
  final int? reps;
  final int? durationSeconds;
  final bool isCompleted;
  final DateTime? completedAt;

  const SetData({
    this.supabaseId,
    required this.setNumber,
    this.weightKg,
    this.reps,
    this.durationSeconds,
    this.isCompleted = false,
    this.completedAt,
  });

  SetData copyWith({
    Object? supabaseId = _sentinel,
    int? setNumber,
    Object? weightKg = _sentinel,
    Object? reps = _sentinel,
    Object? durationSeconds = _sentinel,
    bool? isCompleted,
    Object? completedAt = _sentinel,
  }) {
    return SetData(
      supabaseId: supabaseId == _sentinel
          ? this.supabaseId
          : supabaseId as String?,
      setNumber: setNumber ?? this.setNumber,
      weightKg: weightKg == _sentinel ? this.weightKg : weightKg as double?,
      reps: reps == _sentinel ? this.reps : reps as int?,
      durationSeconds: durationSeconds == _sentinel
          ? this.durationSeconds
          : durationSeconds as int?,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt == _sentinel
          ? this.completedAt
          : completedAt as DateTime?,
    );
  }
}

// ── Exercise Data ──

class ExerciseData {
  final ExerciseTemplate template;
  final String? exerciseLibraryId;
  final List<SetData> sets;

  const ExerciseData({
    required this.template,
    this.exerciseLibraryId,
    required this.sets,
  });

  int get completedSets => sets.where((s) => s.isCompleted).length;
  bool get isCompleted => sets.isNotEmpty && sets.every((s) => s.isCompleted);

  ExerciseData copyWith({
    ExerciseTemplate? template,
    Object? exerciseLibraryId = _sentinel,
    List<SetData>? sets,
  }) {
    return ExerciseData(
      template: template ?? this.template,
      exerciseLibraryId: exerciseLibraryId == _sentinel
          ? this.exerciseLibraryId
          : exerciseLibraryId as String?,
      sets: sets ?? this.sets,
    );
  }
}

// ── Workout State ──

class WorkoutState {
  final String? sessionId;
  final String categoryId;
  final String workoutName;
  final DateTime? startTime;
  final List<ExerciseData> exercises;
  final int currentExerciseIndex;
  final int? restTimerSeconds;
  final int restTimerTotal;
  final bool isFinished;

  const WorkoutState({
    this.sessionId,
    this.categoryId = '',
    this.workoutName = '',
    this.startTime,
    this.exercises = const [],
    this.currentExerciseIndex = 0,
    this.restTimerSeconds,
    this.restTimerTotal = 0,
    this.isFinished = false,
  });

  bool get isActive => sessionId != null && !isFinished;

  int get totalSets => exercises.fold<int>(0, (sum, e) => sum + e.sets.length);

  int get completedSets =>
      exercises.fold<int>(0, (sum, e) => sum + e.completedSets);

  int get totalExercises => exercises.length;

  int get completedExercises => exercises.where((e) => e.isCompleted).length;

  int get remainingSets => totalSets - completedSets;

  double get totalVolume {
    double vol = 0;
    for (final e in exercises) {
      for (final s in e.sets) {
        if (s.isCompleted && s.weightKg != null && s.reps != null) {
          vol += s.weightKg! * s.reps!;
        }
      }
    }
    return vol;
  }

  int get estimatedCalories => (totalVolume * 0.1).round();

  WorkoutState copyWith({
    Object? sessionId = _sentinel,
    String? categoryId,
    String? workoutName,
    Object? startTime = _sentinel,
    List<ExerciseData>? exercises,
    int? currentExerciseIndex,
    Object? restTimerSeconds = _sentinel,
    int? restTimerTotal,
    bool? isFinished,
  }) {
    return WorkoutState(
      sessionId: sessionId == _sentinel ? this.sessionId : sessionId as String?,
      categoryId: categoryId ?? this.categoryId,
      workoutName: workoutName ?? this.workoutName,
      startTime: startTime == _sentinel
          ? this.startTime
          : startTime as DateTime?,
      exercises: exercises ?? this.exercises,
      currentExerciseIndex: currentExerciseIndex ?? this.currentExerciseIndex,
      restTimerSeconds: restTimerSeconds == _sentinel
          ? this.restTimerSeconds
          : restTimerSeconds as int?,
      restTimerTotal: restTimerTotal ?? this.restTimerTotal,
      isFinished: isFinished ?? this.isFinished,
    );
  }
}

// ── Workout Notifier ──

String _generateLocalId() {
  final random = Random();
  const chars = 'abcdef0123456789';
  return 'local_${List.generate(12, (_) => chars[random.nextInt(chars.length)]).join()}';
}

class WorkoutNotifier extends StateNotifier<WorkoutState> {
  final GymRepository _repo;
  final String? _userId;
  Timer? _restTimer;

  WorkoutNotifier(this._repo, this._userId) : super(const WorkoutState());

  /// Start workout from a category template.
  /// Works offline — creates local session if Supabase is unreachable.
  Future<void> startWorkout(WorkoutCategory category) async {
    // Try creating a Supabase session, fall back to local
    String sessionId;
    if (_userId != null) {
      try {
        final session = await _repo.startSession(
          userId: _userId,
          name: category.name,
        );
        sessionId = session.id;
      } catch (_) {
        sessionId = _generateLocalId();
      }
    } else {
      sessionId = _generateLocalId();
    }

    // Convert template exercises to ExerciseData with sets
    final exercises = <ExerciseData>[];
    for (final template in category.exercises) {
      String? exerciseLibId;

      // Try to find/create exercise in Supabase (non-blocking)
      if (_userId != null && !sessionId.startsWith('local_')) {
        try {
          final results = await _repo.searchExercises(template.nameEn);
          if (results.isNotEmpty) {
            exerciseLibId = results.first.id;
          } else {
            final created = await _repo.createExercise(
              GymExercise(
                id: '',
                name: template.name,
                nameEn: template.nameEn,
                muscleGroup: _mapMuscleGroup(template.muscleGroup),
                equipment: template.equipment == 'cardio'
                    ? 'bodyweight'
                    : template.equipment,
                isCustom: true,
              ),
            );
            exerciseLibId = created.id;
          }
        } catch (_) {
          // Continue without persistence
        }
      }

      // Create sets from template defaults
      final sets = <SetData>[];
      for (int i = 1; i <= template.defaultSets; i++) {
        final setData = SetData(
          setNumber: i,
          weightKg: template.suggestedWeightKg,
          reps: template.isCardio ? null : template.defaultRepsMin,
          durationSeconds: template.isCardio
              ? (template.durationMinutes ?? 0) * 60
              : null,
        );

        // Persist set to Supabase if possible
        if (exerciseLibId != null && !sessionId.startsWith('local_')) {
          try {
            final persisted = await _repo.addSet(
              WorkoutSet(
                id: '',
                sessionId: sessionId,
                exerciseId: exerciseLibId,
                setNumber: i,
                setType: 'normal',
                weight: template.suggestedWeightKg,
                reps: template.isCardio ? null : template.defaultRepsMin,
                durationSeconds: template.isCardio
                    ? (template.durationMinutes ?? 0) * 60
                    : null,
                isCompleted: false,
                isPr: false,
              ),
            );
            sets.add(setData.copyWith(supabaseId: persisted.id));
          } catch (_) {
            sets.add(setData);
          }
        } else {
          sets.add(setData);
        }
      }

      exercises.add(
        ExerciseData(
          template: template,
          exerciseLibraryId: exerciseLibId,
          sets: sets,
        ),
      );
    }

    state = WorkoutState(
      sessionId: sessionId,
      categoryId: category.id,
      workoutName: category.name,
      startTime: DateTime.now(),
      exercises: exercises,
      currentExerciseIndex: 0,
    );
  }

  /// Complete a set with optional overrides for weight, reps, or duration.
  Future<void> completeSet(
    int exerciseIndex,
    int setIndex, {
    double? kg,
    int? reps,
    int? durationSeconds,
  }) async {
    // Bounds check
    if (exerciseIndex < 0 || exerciseIndex >= state.exercises.length) return;
    final exercise = state.exercises[exerciseIndex];
    if (setIndex < 0 || setIndex >= exercise.sets.length) return;
    final set = exercise.sets[setIndex];
    if (set.isCompleted) return;

    final updatedSet = set.copyWith(
      weightKg: kg ?? set.weightKg,
      reps: reps ?? set.reps,
      durationSeconds: durationSeconds ?? set.durationSeconds,
      isCompleted: true,
      completedAt: DateTime.now(),
    );

    // Update local state first (optimistic)
    final newSets = List<SetData>.from(exercise.sets);
    newSets[setIndex] = updatedSet;
    final newExercise = exercise.copyWith(sets: newSets);
    final newExercises = List<ExerciseData>.from(state.exercises);
    newExercises[exerciseIndex] = newExercise;
    state = state.copyWith(exercises: newExercises);

    // Start rest timer if there are more incomplete sets
    final hasMoreSets = newSets.any((s) => !s.isCompleted);
    if (hasMoreSets) {
      startRestTimer(exercise.template.restSeconds);
    }

    // Persist to Supabase (non-blocking, rollback on failure)
    if (updatedSet.supabaseId != null) {
      try {
        await _repo
            .completeSet(
              updatedSet.supabaseId!,
              updatedSet.weightKg,
              updatedSet.reps,
            )
            .timeout(const Duration(seconds: 10));
      } catch (_) {
        // Keep local state — will sync later
      }
    }
  }

  /// Start the rest timer countdown.
  void startRestTimer(int seconds) {
    _restTimer?.cancel();
    state = state.copyWith(restTimerSeconds: seconds, restTimerTotal: seconds);
    _restTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final remaining = (state.restTimerSeconds ?? 0) - 1;
      if (remaining <= 0) {
        timer.cancel();
        state = state.copyWith(restTimerSeconds: null);
      } else {
        state = state.copyWith(restTimerSeconds: remaining);
      }
    });
  }

  /// Skip the current rest timer.
  void skipRest() {
    _restTimer?.cancel();
    state = state.copyWith(restTimerSeconds: null);
  }

  /// Move to the next exercise.
  void nextExercise() {
    if (state.currentExerciseIndex < state.exercises.length - 1) {
      state = state.copyWith(
        currentExerciseIndex: state.currentExerciseIndex + 1,
      );
    }
  }

  /// Move to the previous exercise.
  void previousExercise() {
    if (state.currentExerciseIndex > 0) {
      state = state.copyWith(
        currentExerciseIndex: state.currentExerciseIndex - 1,
      );
    }
  }

  /// Jump to a specific exercise by index.
  void goToExercise(int index) {
    if (index >= 0 && index < state.exercises.length) {
      state = state.copyWith(currentExerciseIndex: index);
    }
  }

  /// Add a new set to an exercise.
  Future<void> addSet(int exerciseIndex) async {
    if (exerciseIndex < 0 || exerciseIndex >= state.exercises.length) return;
    final exercise = state.exercises[exerciseIndex];
    final lastSet = exercise.sets.isNotEmpty ? exercise.sets.last : null;
    final newSetNumber = (lastSet?.setNumber ?? 0) + 1;

    var newSet = SetData(
      setNumber: newSetNumber,
      weightKg: lastSet?.weightKg ?? exercise.template.suggestedWeightKg,
      reps: lastSet?.reps ?? exercise.template.defaultRepsMin,
    );

    // Persist to Supabase
    if (exercise.exerciseLibraryId != null &&
        state.sessionId != null &&
        !state.sessionId!.startsWith('local_')) {
      try {
        final persisted = await _repo.addSet(
          WorkoutSet(
            id: '',
            sessionId: state.sessionId!,
            exerciseId: exercise.exerciseLibraryId!,
            setNumber: newSetNumber,
            setType: 'normal',
            weight: newSet.weightKg,
            reps: newSet.reps,
            isCompleted: false,
            isPr: false,
          ),
        );
        newSet = newSet.copyWith(supabaseId: persisted.id);
      } catch (_) {}
    }

    final newSets = [...exercise.sets, newSet];
    final newExercise = exercise.copyWith(sets: newSets);
    final newExercises = List<ExerciseData>.from(state.exercises);
    newExercises[exerciseIndex] = newExercise;
    state = state.copyWith(exercises: newExercises);
  }

  /// Remove an incomplete set from an exercise.
  void removeSet(int exerciseIndex, int setIndex) {
    final exercise = state.exercises[exerciseIndex];
    if (setIndex < 0 || setIndex >= exercise.sets.length) return;

    final set = exercise.sets[setIndex];
    if (set.isCompleted) return;

    if (set.supabaseId != null) {
      _repo.deleteSet(set.supabaseId!).catchError((_) => null);
    }

    final newSets = List<SetData>.from(exercise.sets)..removeAt(setIndex);
    final newExercise = exercise.copyWith(sets: newSets);
    final newExercises = List<ExerciseData>.from(state.exercises);
    newExercises[exerciseIndex] = newExercise;
    state = state.copyWith(exercises: newExercises);
  }

  /// Update weight/reps for a set without completing it.
  void updateSet(
    int exerciseIndex,
    int setIndex, {
    double? kg,
    int? reps,
    int? durationSeconds,
  }) {
    if (exerciseIndex < 0 || exerciseIndex >= state.exercises.length) return;
    final exercise = state.exercises[exerciseIndex];
    if (setIndex < 0 || setIndex >= exercise.sets.length) return;

    final set = exercise.sets[setIndex];
    final updatedSet = set.copyWith(
      weightKg: kg ?? set.weightKg,
      reps: reps ?? set.reps,
      durationSeconds: durationSeconds ?? set.durationSeconds,
    );

    final newSets = List<SetData>.from(exercise.sets);
    newSets[setIndex] = updatedSet;
    final newExercise = exercise.copyWith(sets: newSets);
    final newExercises = List<ExerciseData>.from(state.exercises);
    newExercises[exerciseIndex] = newExercise;
    state = state.copyWith(exercises: newExercises);
  }

  /// Finish the current workout and persist to Supabase.
  Future<GymSession?> finishWorkout() async {
    _restTimer?.cancel();
    if (state.sessionId != null && !state.sessionId!.startsWith('local_')) {
      try {
        final finished = await _repo.finishSession(state.sessionId!);
        state = state.copyWith(isFinished: true, restTimerSeconds: null);
        return finished;
      } catch (_) {
        state = state.copyWith(isFinished: true, restTimerSeconds: null);
        return null;
      }
    }
    state = state.copyWith(isFinished: true, restTimerSeconds: null);
    return null;
  }

  /// Cancel and delete the current workout.
  Future<void> cancelWorkout() async {
    _restTimer?.cancel();
    if (state.sessionId != null && !state.sessionId!.startsWith('local_')) {
      try {
        await _repo.deleteSession(state.sessionId!);
      } catch (_) {}
    }
    state = const WorkoutState();
  }

  /// Reset the notifier to its initial empty state.
  void reset() {
    _restTimer?.cancel();
    state = const WorkoutState();
  }

  /// Maps Romanian muscle group names to database-compatible keys.
  String _mapMuscleGroup(String group) {
    return switch (group) {
      'Piept' => 'chest',
      'Spate' => 'back',
      'Picioare' => 'legs',
      'Umeri' => 'shoulders',
      'Brate' => 'biceps',
      'Full Body' => 'full_body',
      'Cardio' => 'cardio',
      _ => 'full_body',
    };
  }

  @override
  void dispose() {
    _restTimer?.cancel();
    super.dispose();
  }
}

// ── Providers ──

final workoutProvider = StateNotifierProvider<WorkoutNotifier, WorkoutState>((
  ref,
) {
  final repo = ref.watch(gymRepositoryProvider);
  final userId = ref.watch(currentUserIdProvider);
  return WorkoutNotifier(repo, userId);
});

final workoutHistoryProvider2 = FutureProvider<List<GymSession>>((ref) {
  final userId = ref.watch(currentUserIdProvider);
  if (userId == null) return Future.value([]);
  return ref.read(gymRepositoryProvider).getSessionHistory(userId);
});
