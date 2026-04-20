import 'dart:math';
import '../../models/daily_health_log.dart';

class LongevityResult {
  final double scoreNutrition;
  final double maxNutrition;
  final double scoreHydration;
  final double maxHydration;
  final double scoreMovement;
  final double maxMovement;
  final double scoreSleep;
  final double maxSleep;
  final double scoreRecovery;
  final double maxRecovery;
  final double scoreConsistency;
  final double maxConsistency;
  final double scoreStrength;
  final double maxStrength;
  final double totalScore;
  final int daysWithData;
  final bool healthkitConnected;
  final bool isBuilding;
  final double sleepDebtHours;
  final double avgSleepHours;
  final List<double> dailyScores;

  const LongevityResult({
    required this.scoreNutrition,
    required this.maxNutrition,
    required this.scoreHydration,
    required this.maxHydration,
    required this.scoreMovement,
    required this.maxMovement,
    required this.scoreSleep,
    required this.maxSleep,
    required this.scoreRecovery,
    required this.maxRecovery,
    required this.scoreConsistency,
    required this.maxConsistency,
    required this.scoreStrength,
    required this.maxStrength,
    required this.totalScore,
    required this.daysWithData,
    required this.healthkitConnected,
    required this.isBuilding,
    this.sleepDebtHours = 0,
    this.avgSleepHours = 0,
    this.dailyScores = const [],
  });

  static const empty = LongevityResult(
    scoreNutrition: 0,
    maxNutrition: 18,
    scoreHydration: 0,
    maxHydration: 8,
    scoreMovement: 0,
    maxMovement: 15,
    scoreSleep: 0,
    maxSleep: 18,
    scoreRecovery: 0,
    maxRecovery: 8,
    scoreConsistency: 0,
    maxConsistency: 18,
    scoreStrength: 0,
    maxStrength: 15,
    totalScore: 0,
    daysWithData: 0,
    healthkitConnected: false,
    isBuilding: true,
    sleepDebtHours: 0,
    avgSleepHours: 0,
    dailyScores: [],
  );
}

class SleepDebtInfo {
  final double debtHours;
  final double avgSleep;
  final int recoveryNights;

  const SleepDebtInfo({
    required this.debtHours,
    required this.avgSleep,
    required this.recoveryNights,
  });
}

class LongevityCalculator {
  /// Calculate the daily sub-scores for a single day snapshot.
  /// Distribution: Nutrition(18) + Hydration(8) + Movement(15) + Sleep(18) + Recovery(8) + Consistency(18) + Strength(15) = 100
  static DailyHealthLog calculateDayScores({
    required String userId,
    required DateTime date,
    required int totalCalories,
    required int calorieTarget,
    required double? avgHealthScore,
    required int mealsLogged,
    required int waterGlasses,
    required int waterTarget,
    required int? steps,
    required int exercisesCompleted,
    required int exercisesTotal,
    required int? restingHeartRate,
    required double? hrvMs,
    required double? activeEnergyKcal,
    required double? sleepHours,
    required double sleepTarget,
    required bool healthkitConnected,
    required int currentStreak,
    required bool gymSessionToday,
    required double gymVolumeToday,
    required double avgGymVolume,
    required int gymSessionsThisWeek,
    required int targetGymSessionsPerWeek,
  }) {
    // ── NUTRITION (18 pts) ──
    double nutritionCalorie = 0;
    if (calorieTarget > 0 && totalCalories > 0) {
      final ratio = totalCalories / calorieTarget;
      nutritionCalorie = 7 * max(0, 1 - (ratio - 1.0).abs()).toDouble();
    }
    double nutritionHealth = 0;
    if (avgHealthScore != null && avgHealthScore > 0) {
      nutritionHealth = (avgHealthScore.clamp(0, 10) * 0.7).toDouble();
    }
    double nutritionMacro = mealsLogged > 0 ? min(4, mealsLogged * 1.33) : 0;
    final scoreNutrition = (nutritionCalorie + nutritionHealth + nutritionMacro)
        .clamp(0.0, 18.0);

    // ── HYDRATION (8 pts) ──
    double scoreHydration = 0;
    if (waterTarget > 0) {
      scoreHydration = (8 * (waterGlasses / waterTarget).clamp(0.0, 1.0))
          .toDouble();
    }

    // ── MOVEMENT (15 pts) ──
    double scoreMovement = 0;
    if (healthkitConnected && steps != null) {
      final stepScore = (9 * (steps / 8000).clamp(0.0, 1.0)).toDouble();
      final exerciseScore = exercisesTotal > 0
          ? (6 * (exercisesCompleted / exercisesTotal).clamp(0.0, 1.0))
                .toDouble()
          : 0.0;
      scoreMovement = (stepScore + exerciseScore).clamp(0.0, 15.0);
    } else {
      scoreMovement = exercisesTotal > 0
          ? (15 * (exercisesCompleted / exercisesTotal).clamp(0.0, 1.0))
                .toDouble()
          : 0.0;
    }

    // ── SLEEP (18 pts) ──
    double scoreSleep = 0;
    if (sleepHours != null && sleepHours > 0) {
      double durationScore;
      if (sleepHours >= 7 && sleepHours <= 9) {
        durationScore = 13.0;
      } else if (sleepHours < 7) {
        durationScore = (13 * ((sleepHours - 2) / 5).clamp(0.0, 1.0));
      } else {
        durationScore = max(7, 13 - (sleepHours - 9) * 2.0);
      }
      double targetScore = 0;
      if (sleepTarget > 0) {
        final ratio = sleepHours / sleepTarget;
        targetScore = (5 * max(0, 1 - (ratio - 1.0).abs())).toDouble();
      }
      scoreSleep = (durationScore + targetScore).clamp(0.0, 18.0);
    }

    // ── RECOVERY (8 pts) ──
    double scoreRecovery = 0;
    if (healthkitConnected) {
      if (restingHeartRate != null) {
        final hrScore =
            5 * max(0, 1 - ((restingHeartRate - 60) / 20).clamp(0.0, 1.0));
        scoreRecovery += hrScore;
      }
      if (hrvMs != null) {
        final safeHrv = hrvMs < 0 ? 0.0 : hrvMs;
        final hrvScore = 3 * ((safeHrv - 20) / 30).clamp(0.0, 1.0);
        scoreRecovery += hrvScore;
      }
      scoreRecovery = scoreRecovery.clamp(0.0, 8.0);
    }

    // ── CONSISTENCY (18 pts) ──
    final streakBonus = min(5, currentStreak * 0.5).toDouble();
    final mealsDay = mealsLogged > 0 ? 1.0 : 0.0;
    final exerciseDay = exercisesCompleted > 0 ? 1.0 : 0.0;
    final sleepDay = (sleepHours != null && sleepHours >= 6) ? 1.0 : 0.0;
    final scoreConsistency =
        (mealsDay * 5 + exerciseDay * 4 + sleepDay * 4 + streakBonus).clamp(
          0.0,
          18.0,
        );

    // ── STRENGTH (15 pts) ──
    double scoreStrength = 0;
    // Workout completed today: 6 pts
    if (gymSessionToday) {
      scoreStrength += 6.0;
    }
    // Volume vs personal avg: 5 pts
    if (gymSessionToday && gymVolumeToday > 0 && avgGymVolume > 0) {
      final volumeRatio = (gymVolumeToday / avgGymVolume).clamp(0.0, 1.2);
      scoreStrength += (5 * (volumeRatio / 1.2)).clamp(0.0, 5.0);
    }
    // Training frequency this week: 4 pts
    if (targetGymSessionsPerWeek > 0) {
      final freqRatio = (gymSessionsThisWeek / targetGymSessionsPerWeek).clamp(
        0.0,
        1.0,
      );
      scoreStrength += (4 * freqRatio);
    }
    scoreStrength = scoreStrength.clamp(0.0, 15.0);

    final totalScore =
        scoreNutrition +
        scoreHydration +
        scoreMovement +
        scoreSleep +
        scoreRecovery +
        scoreConsistency +
        scoreStrength;

    return DailyHealthLog(
      userId: userId,
      logDate: date,
      steps: steps,
      restingHeartRate: restingHeartRate,
      hrvMs: hrvMs,
      activeEnergyKcal: activeEnergyKcal,
      sleepHours: sleepHours,
      sleepTarget: sleepTarget,
      waterGlasses: waterGlasses,
      waterTarget: waterTarget,
      mealsLogged: mealsLogged,
      avgHealthScore: avgHealthScore,
      totalCalories: totalCalories,
      calorieTarget: calorieTarget,
      exercisesCompleted: exercisesCompleted,
      exercisesTotal: exercisesTotal,
      scoreNutrition: scoreNutrition,
      scoreHydration: scoreHydration,
      scoreMovement: scoreMovement,
      scoreSleep: scoreSleep,
      scoreRecovery: scoreRecovery,
      scoreConsistency: scoreConsistency,
      scoreStrength: scoreStrength,
      totalScore: totalScore.clamp(0, 100),
      healthkitConnected: healthkitConnected,
      gymSessionToday: gymSessionToday,
      gymVolumeToday: gymVolumeToday,
      gymSessionsThisWeek: gymSessionsThisWeek,
    );
  }

  /// Calculate 7-day sleep debt.
  static SleepDebtInfo calculateSleepDebt(List<DailyHealthLog> logs) {
    if (logs.isEmpty) {
      return const SleepDebtInfo(debtHours: 0, avgSleep: 0, recoveryNights: 0);
    }

    double totalSleep = 0;
    double totalTarget = 0;
    int daysWithSleep = 0;

    for (final log in logs) {
      if (log.sleepHours != null && log.sleepHours! > 0) {
        totalSleep += log.sleepHours!;
        totalTarget += log.sleepTarget;
        daysWithSleep++;
      } else {
        totalTarget += log.sleepTarget;
      }
    }

    final debt = max(0, totalTarget - totalSleep).toDouble();
    final avgSleep = daysWithSleep > 0 ? totalSleep / daysWithSleep : 0.0;
    final recoveryNights = debt > 0 ? (debt / 1.0).ceil() : 0;

    return SleepDebtInfo(
      debtHours: debt,
      avgSleep: avgSleep,
      recoveryNights: recoveryNights,
    );
  }

  /// Calculate the 7-day rolling average from daily logs.
  static LongevityResult calculateRollingAverage(List<DailyHealthLog> logs) {
    if (logs.isEmpty) return LongevityResult.empty;

    final daysWithData = logs.length;
    final isBuilding = daysWithData < 7;
    final hasHealthKit = logs.any((l) => l.healthkitConnected);

    double avgNutrition = 0;
    double avgHydration = 0;
    double avgMovement = 0;
    double avgSleep = 0;
    double avgRecovery = 0;
    double avgConsistency = 0;
    double avgStrength = 0;

    for (final log in logs) {
      avgNutrition += log.scoreNutrition;
      avgHydration += log.scoreHydration;
      avgMovement += log.scoreMovement;
      avgSleep += log.scoreSleep;
      avgRecovery += log.scoreRecovery;
      avgConsistency += log.scoreConsistency;
      avgStrength += log.scoreStrength;
    }

    final divisor = max(min(daysWithData, 7), 1).toDouble();
    avgNutrition /= divisor;
    avgHydration /= divisor;
    avgMovement /= divisor;
    avgSleep /= divisor;
    avgRecovery /= divisor;
    avgConsistency /= divisor;
    avgStrength /= divisor;

    double maxNutrition = 18;
    double maxHydration = 8;
    double maxMovement = 15;
    double maxSleep = 18;
    double maxRecovery = 8;
    double maxConsistency = 18;
    double maxStrength = 15;

    if (!hasHealthKit) {
      maxRecovery = 0;
      maxConsistency = 22;
      maxNutrition = 22;
      avgConsistency = avgConsistency * (22 / 18);
      avgNutrition = avgNutrition * (22 / 18);
      avgRecovery = 0;
    }

    final hasSleepData = logs.any(
      (l) => l.sleepHours != null && l.sleepHours! > 0,
    );
    if (!hasSleepData) {
      maxSleep = 0;
      maxNutrition += 7;
      maxMovement += 5;
      maxConsistency += 6;
      if (avgNutrition > 0) avgNutrition *= (maxNutrition / 18);
      if (avgMovement > 0) avgMovement *= (maxMovement / 15);
      if (avgConsistency > 0) avgConsistency *= (maxConsistency / 18);
      avgSleep = 0;
    }

    // If no gym data at all, redistribute strength points
    final hasGymData = logs.any((l) => l.gymSessionToday);
    if (!hasGymData) {
      maxStrength = 0;
      maxMovement += 8;
      maxConsistency += 7;
      if (avgMovement > 0) avgMovement *= (maxMovement / 15);
      if (avgConsistency > 0) avgConsistency *= (maxConsistency / 18);
      avgStrength = 0;
    }

    final totalScore =
        (avgNutrition +
                avgHydration +
                avgMovement +
                avgSleep +
                avgRecovery +
                avgConsistency +
                avgStrength)
            .clamp(0, 100)
            .toDouble();

    final sleepDebt = calculateSleepDebt(logs);

    final sortedLogs = List<DailyHealthLog>.from(logs)
      ..sort((a, b) => a.logDate.compareTo(b.logDate));
    final dailyScores = sortedLogs
        .map((l) => l.totalScore.clamp(0.0, 100.0))
        .toList();

    return LongevityResult(
      scoreNutrition: avgNutrition.clamp(0, maxNutrition),
      maxNutrition: maxNutrition,
      scoreHydration: avgHydration.clamp(0, maxHydration),
      maxHydration: maxHydration,
      scoreMovement: avgMovement.clamp(0, maxMovement),
      maxMovement: maxMovement,
      scoreSleep: avgSleep.clamp(0, maxSleep),
      maxSleep: maxSleep,
      scoreRecovery: avgRecovery.clamp(0, maxRecovery),
      maxRecovery: maxRecovery,
      scoreConsistency: avgConsistency.clamp(0, maxConsistency),
      maxConsistency: maxConsistency,
      scoreStrength: avgStrength.clamp(0, maxStrength),
      maxStrength: maxStrength,
      totalScore: totalScore,
      daysWithData: daysWithData,
      healthkitConnected: hasHealthKit,
      isBuilding: isBuilding,
      sleepDebtHours: sleepDebt.debtHours,
      avgSleepHours: sleepDebt.avgSleep,
      dailyScores: dailyScores,
    );
  }
}
