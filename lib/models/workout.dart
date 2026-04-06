class WorkoutPlan {
  final String id;
  final String name;
  final String description;
  final String goalType; // 'slabesc', 'masa', 'mentin'
  final int daysPerWeek;
  final List<WorkoutDay> days;

  const WorkoutPlan({
    required this.id,
    required this.name,
    required this.description,
    required this.goalType,
    required this.daysPerWeek,
    required this.days,
  });
}

class WorkoutDay {
  final int dayNumber;
  final String name; // e.g., "Push Day", "Cardio"
  final String focus; // e.g., "Piept, Umeri, Triceps"
  final List<Exercise> exercises;
  final int estimatedMinutes;
  final int estimatedCalories;

  const WorkoutDay({
    required this.dayNumber,
    required this.name,
    required this.focus,
    required this.exercises,
    required this.estimatedMinutes,
    required this.estimatedCalories,
  });
}

class Exercise {
  final String name;
  final int sets;
  final String reps; // "12" or "30 sec" or "AMRAP"
  final int restSeconds;
  final String? notes;

  const Exercise({
    required this.name,
    required this.sets,
    required this.reps,
    required this.restSeconds,
    this.notes,
  });
}
