import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/wellness_exercise.dart';
import '../core/utils/longevity_calculator.dart';
import '../repositories/daily_health_repository.dart';
import '../repositories/water_repository.dart';
import '../repositories/meal_repository.dart';
import '../repositories/wellness_repository.dart';
import '../repositories/profile_repository.dart';
import '../repositories/gym_repository.dart';
import '../services/health_service.dart';

class DailySnapshotService {
  final DailyHealthRepository _healthRepo;
  final WaterRepository _waterRepo;
  final MealRepository _mealRepo;
  final WellnessRepository _wellnessRepo;
  final ProfileRepository _profileRepo;
  final HealthService _healthService;
  final GymRepository _gymRepo;

  DailySnapshotService({
    required DailyHealthRepository healthRepo,
    required WaterRepository waterRepo,
    required MealRepository mealRepo,
    required WellnessRepository wellnessRepo,
    required ProfileRepository profileRepo,
    required HealthService healthService,
    required GymRepository gymRepo,
  }) : _healthRepo = healthRepo,
       _waterRepo = waterRepo,
       _mealRepo = mealRepo,
       _wellnessRepo = wellnessRepo,
       _profileRepo = profileRepo,
       _healthService = healthService,
       _gymRepo = gymRepo;

  /// Get manually logged sleep hours for today.
  Future<double?> getManualSleepHours() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now();
    final key = 'manual_sleep_${today.year}_${today.month}_${today.day}';
    final value = prefs.getDouble(key);
    return value;
  }

  /// Save manually logged sleep hours for today.
  Future<void> saveManualSleepHours(double hours) async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now();
    final key = 'manual_sleep_${today.year}_${today.month}_${today.day}';
    await prefs.setDouble(key, hours);
  }

  /// Capture today's snapshot and update the user's longevity score.
  Future<LongevityResult> captureAndScore(String userId) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    // Gather profile
    final profile = await _profileRepo.getProfile(userId);
    if (profile == null) return LongevityResult.empty;

    // Gather today's data in parallel
    final results = await Future.wait([
      _mealRepo.getTodayMeals(userId),
      _waterRepo.getWaterLog(userId, today),
      _wellnessRepo.getTodayCompletions(userId),
      _getHealthKitData(),
      getManualSleepHours(),
      _getGymData(userId, today),
    ]);

    if (results.length < 6) return LongevityResult.empty;

    final meals = results[0] as List;
    final waterLog = results[1] as WaterLog?;
    final completedIds = results[2] as Set<String>;
    final hkData = results[3] as _HealthKitData;
    final manualSleep = results[4] as double?;
    final gymData = results[5] as _GymData;

    // Sleep: prefer HealthKit, fallback to manual
    final sleepHours = hkData.sleepHours ?? manualSleep;

    // Calculate meal metrics
    final totalCalories = meals.fold(
      0,
      (sum, m) => sum + (m.totalCalories as num).toInt(),
    );
    final healthScores = meals
        .where((m) => m.healthScore != null && m.healthScore > 0)
        .map((m) => (m.healthScore as num).toInt())
        .toList();
    final avgHealthScore = healthScores.isNotEmpty
        ? healthScores.reduce((a, b) => a + b) / healthScores.length
        : null;

    // Calculate exercise metrics
    final exercises = WellnessExercise.forGoal(profile.goal);
    final completedCount = exercises
        .where((e) => completedIds.contains(e.id))
        .length;

    // Target gym sessions per week based on goal
    int targetGymSessions;
    switch (profile.goal.name) {
      case 'masa':
      case 'performanta':
        targetGymSessions = 4;
      case 'remodelare':
        targetGymSessions = 4;
      case 'slabesc':
        targetGymSessions = 3;
      default:
        targetGymSessions = 3;
    }

    // Calculate today's scores
    final dayLog = LongevityCalculator.calculateDayScores(
      userId: userId,
      date: today,
      totalCalories: totalCalories,
      calorieTarget: profile.dailyCalorieTarget,
      avgHealthScore: avgHealthScore?.toDouble(),
      mealsLogged: meals.length,
      waterGlasses: waterLog?.glasses ?? 0,
      waterTarget: waterLog?.target ?? profile.waterGoalGlasses,
      steps: hkData.steps,
      exercisesCompleted: completedCount,
      exercisesTotal: exercises.length,
      restingHeartRate: hkData.restingHR,
      hrvMs: hkData.hrv,
      activeEnergyKcal: hkData.activeEnergy,
      sleepHours: sleepHours,
      sleepTarget: 8.0,
      healthkitConnected: _healthService.isAuthorized,
      currentStreak: profile.currentStreak,
      gymSessionToday: gymData.hasSessionToday,
      gymVolumeToday: gymData.volumeToday,
      avgGymVolume: gymData.avgVolume,
      gymSessionsThisWeek: gymData.sessionsThisWeek,
      targetGymSessionsPerWeek: targetGymSessions,
    );

    // Upsert today's log
    await _healthRepo.upsertDailyLog(dayLog);

    // Get last 7 days of logs for rolling average
    final recentLogs = await _healthRepo.getLatestLogs(userId, 7);
    final result = LongevityCalculator.calculateRollingAverage(recentLogs);

    // Update profile longevity score
    if (!result.isBuilding) {
      await _profileRepo.updateProfile(
        profile.copyWith(longevityScore: result.totalScore.round()),
      );
    }

    return result;
  }

  Future<_GymData> _getGymData(String userId, DateTime today) async {
    try {
      // Get recent sessions (last 30 to calculate averages)
      final sessions = await _gymRepo.getSessionHistory(
        userId,
        limit: 30,
        offset: 0,
      );

      final todaysSessions = sessions.where((s) {
        if (s.finishedAt == null) return false;
        final d = s.startedAt;
        return d.year == today.year &&
            d.month == today.month &&
            d.day == today.day;
      }).toList();

      // Sessions in last 7 days
      final weekAgo = today.subtract(const Duration(days: 7));
      final weekSessions = sessions.where((s) {
        return s.finishedAt != null && s.startedAt.isAfter(weekAgo);
      }).length;

      // Today's volume
      final volumeToday = todaysSessions.fold<double>(
        0,
        (sum, s) => sum + (s.totalVolume ?? 0),
      );

      // Average volume per session (from completed sessions)
      final completedSessions = sessions
          .where((s) => s.finishedAt != null && (s.totalVolume ?? 0) > 0)
          .toList();
      final avgVolume = completedSessions.isNotEmpty
          ? completedSessions.fold<double>(
                  0,
                  (sum, s) => sum + (s.totalVolume ?? 0),
                ) /
                completedSessions.length
          : 0.0;

      return _GymData(
        hasSessionToday: todaysSessions.isNotEmpty,
        volumeToday: volumeToday,
        avgVolume: avgVolume,
        sessionsThisWeek: weekSessions,
      );
    } catch (e) {
      if (kDebugMode) debugPrint('[DailySnapshotService] gym data error: $e');
      return _GymData();
    }
  }

  Future<_HealthKitData> _getHealthKitData() async {
    if (!_healthService.isAuthorized) {
      return _HealthKitData();
    }
    final results = await Future.wait([
      _healthService.getTodaySteps(),
      _healthService.getRestingHeartRate(),
      _healthService.getHRV(),
      _healthService.getActiveEnergy(),
      _healthService.getSleepHours(),
    ]);
    return _HealthKitData(
      steps: results[0] as int?,
      restingHR: results[1] as int?,
      hrv: results[2] as double?,
      activeEnergy: results[3] as double?,
      sleepHours: results[4] as double?,
    );
  }
}

class _HealthKitData {
  final int? steps;
  final int? restingHR;
  final double? hrv;
  final double? activeEnergy;
  final double? sleepHours;

  _HealthKitData({
    this.steps,
    this.restingHR,
    this.hrv,
    this.activeEnergy,
    this.sleepHours,
  });
}

class _GymData {
  final bool hasSessionToday;
  final double volumeToday;
  final double avgVolume;
  final int sessionsThisWeek;

  _GymData({
    this.hasSessionToday = false,
    this.volumeToday = 0,
    this.avgVolume = 0,
    this.sessionsThisWeek = 0,
  });
}
