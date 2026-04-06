class DailyHealthLog {
  final String? id;
  final String userId;
  final DateTime logDate;
  final int? steps;
  final int? restingHeartRate;
  final double? hrvMs;
  final double? activeEnergyKcal;
  final double? sleepHours;
  final double sleepTarget;
  final int waterGlasses;
  final int waterTarget;
  final int mealsLogged;
  final double? avgHealthScore;
  final int totalCalories;
  final int calorieTarget;
  final int exercisesCompleted;
  final int exercisesTotal;
  final double scoreNutrition;
  final double scoreHydration;
  final double scoreMovement;
  final double scoreSleep;
  final double scoreRecovery;
  final double scoreConsistency;
  final double scoreStrength;
  final double totalScore;
  final bool healthkitConnected;
  final bool gymSessionToday;
  final double gymVolumeToday;
  final int gymSessionsThisWeek;

  const DailyHealthLog({
    this.id,
    required this.userId,
    required this.logDate,
    this.steps,
    this.restingHeartRate,
    this.hrvMs,
    this.activeEnergyKcal,
    this.sleepHours,
    this.sleepTarget = 8.0,
    this.waterGlasses = 0,
    this.waterTarget = 8,
    this.mealsLogged = 0,
    this.avgHealthScore,
    this.totalCalories = 0,
    this.calorieTarget = 2000,
    this.exercisesCompleted = 0,
    this.exercisesTotal = 0,
    this.scoreNutrition = 0,
    this.scoreHydration = 0,
    this.scoreMovement = 0,
    this.scoreSleep = 0,
    this.scoreRecovery = 0,
    this.scoreConsistency = 0,
    this.scoreStrength = 0,
    this.totalScore = 0,
    this.healthkitConnected = false,
    this.gymSessionToday = false,
    this.gymVolumeToday = 0,
    this.gymSessionsThisWeek = 0,
  });

  factory DailyHealthLog.fromJson(Map<String, dynamic> json) {
    return DailyHealthLog(
      id: json['id'] as String?,
      userId: json['user_id'] as String,
      logDate: DateTime.parse(json['log_date'] as String),
      steps: (json['steps'] as num?)?.toInt(),
      restingHeartRate: (json['resting_heart_rate'] as num?)?.toInt(),
      hrvMs: (json['hrv_ms'] as num?)?.toDouble(),
      activeEnergyKcal: (json['active_energy_kcal'] as num?)?.toDouble(),
      sleepHours: (json['sleep_hours'] as num?)?.toDouble(),
      sleepTarget: (json['sleep_target'] as num?)?.toDouble() ?? 8.0,
      waterGlasses: (json['water_glasses'] as num?)?.toInt() ?? 0,
      waterTarget: (json['water_target'] as num?)?.toInt() ?? 8,
      mealsLogged: (json['meals_logged'] as num?)?.toInt() ?? 0,
      avgHealthScore: (json['avg_health_score'] as num?)?.toDouble(),
      totalCalories: (json['total_calories'] as num?)?.toInt() ?? 0,
      calorieTarget: (json['calorie_target'] as num?)?.toInt() ?? 2000,
      exercisesCompleted: (json['exercises_completed'] as num?)?.toInt() ?? 0,
      exercisesTotal: (json['exercises_total'] as num?)?.toInt() ?? 0,
      scoreNutrition: (json['score_nutrition'] as num?)?.toDouble() ?? 0,
      scoreHydration: (json['score_hydration'] as num?)?.toDouble() ?? 0,
      scoreMovement: (json['score_movement'] as num?)?.toDouble() ?? 0,
      scoreSleep: (json['score_sleep'] as num?)?.toDouble() ?? 0,
      scoreRecovery: (json['score_recovery'] as num?)?.toDouble() ?? 0,
      scoreConsistency: (json['score_consistency'] as num?)?.toDouble() ?? 0,
      scoreStrength: (json['score_strength'] as num?)?.toDouble() ?? 0,
      totalScore: (json['total_score'] as num?)?.toDouble() ?? 0,
      healthkitConnected: json['healthkit_connected'] as bool? ?? false,
      gymSessionToday: json['gym_session_today'] as bool? ?? false,
      gymVolumeToday: (json['gym_volume_today'] as num?)?.toDouble() ?? 0,
      gymSessionsThisWeek: (json['gym_sessions_this_week'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'user_id': userId,
        'log_date': logDate.toIso8601String().substring(0, 10),
        'steps': steps,
        'resting_heart_rate': restingHeartRate,
        'hrv_ms': hrvMs,
        'active_energy_kcal': activeEnergyKcal,
        'sleep_hours': sleepHours,
        'sleep_target': sleepTarget,
        'water_glasses': waterGlasses,
        'water_target': waterTarget,
        'meals_logged': mealsLogged,
        'avg_health_score': avgHealthScore,
        'total_calories': totalCalories,
        'calorie_target': calorieTarget,
        'exercises_completed': exercisesCompleted,
        'exercises_total': exercisesTotal,
        'score_nutrition': scoreNutrition,
        'score_hydration': scoreHydration,
        'score_movement': scoreMovement,
        'score_sleep': scoreSleep,
        'score_recovery': scoreRecovery,
        'score_consistency': scoreConsistency,
        'score_strength': scoreStrength,
        'total_score': totalScore,
        'healthkit_connected': healthkitConnected,
        'gym_session_today': gymSessionToday,
        'gym_volume_today': gymVolumeToday,
        'gym_sessions_this_week': gymSessionsThisWeek,
      };

  DailyHealthLog copyWith({
    String? id,
    String? userId,
    DateTime? logDate,
    int? steps,
    int? restingHeartRate,
    double? hrvMs,
    double? activeEnergyKcal,
    double? sleepHours,
    double? sleepTarget,
    int? waterGlasses,
    int? waterTarget,
    int? mealsLogged,
    double? avgHealthScore,
    int? totalCalories,
    int? calorieTarget,
    int? exercisesCompleted,
    int? exercisesTotal,
    double? scoreNutrition,
    double? scoreHydration,
    double? scoreMovement,
    double? scoreSleep,
    double? scoreRecovery,
    double? scoreConsistency,
    double? scoreStrength,
    double? totalScore,
    bool? healthkitConnected,
    bool? gymSessionToday,
    double? gymVolumeToday,
    int? gymSessionsThisWeek,
  }) {
    return DailyHealthLog(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      logDate: logDate ?? this.logDate,
      steps: steps ?? this.steps,
      restingHeartRate: restingHeartRate ?? this.restingHeartRate,
      hrvMs: hrvMs ?? this.hrvMs,
      activeEnergyKcal: activeEnergyKcal ?? this.activeEnergyKcal,
      sleepHours: sleepHours ?? this.sleepHours,
      sleepTarget: sleepTarget ?? this.sleepTarget,
      waterGlasses: waterGlasses ?? this.waterGlasses,
      waterTarget: waterTarget ?? this.waterTarget,
      mealsLogged: mealsLogged ?? this.mealsLogged,
      avgHealthScore: avgHealthScore ?? this.avgHealthScore,
      totalCalories: totalCalories ?? this.totalCalories,
      calorieTarget: calorieTarget ?? this.calorieTarget,
      exercisesCompleted: exercisesCompleted ?? this.exercisesCompleted,
      exercisesTotal: exercisesTotal ?? this.exercisesTotal,
      scoreNutrition: scoreNutrition ?? this.scoreNutrition,
      scoreHydration: scoreHydration ?? this.scoreHydration,
      scoreMovement: scoreMovement ?? this.scoreMovement,
      scoreSleep: scoreSleep ?? this.scoreSleep,
      scoreRecovery: scoreRecovery ?? this.scoreRecovery,
      scoreConsistency: scoreConsistency ?? this.scoreConsistency,
      scoreStrength: scoreStrength ?? this.scoreStrength,
      totalScore: totalScore ?? this.totalScore,
      healthkitConnected: healthkitConnected ?? this.healthkitConnected,
      gymSessionToday: gymSessionToday ?? this.gymSessionToday,
      gymVolumeToday: gymVolumeToday ?? this.gymVolumeToday,
      gymSessionsThisWeek: gymSessionsThisWeek ?? this.gymSessionsThisWeek,
    );
  }
}
