// ignore_for_file: avoid_classes_with_only_static_members
// ─────────────────────────────────────────────────────────────
// DEMO MODE — activated with --dart-define=DEMO_MODE=true
// Used exclusively for App Store screenshots. Never ships in
// production (bool.fromEnvironment is false unless explicitly set).
// ─────────────────────────────────────────────────────────────

import 'package:vita_cal/core/utils/calorie_calculator.dart';
import 'package:vita_cal/models/meal.dart';
import 'package:vita_cal/models/profile.dart';
import 'package:vita_cal/models/weight_log.dart';
import 'package:vita_cal/providers/subscription_provider.dart';

/// True only when app is launched with --dart-define=DEMO_MODE=true.
const bool kDemoMode = bool.fromEnvironment('DEMO_MODE');

const String _kDemoUserId = 'demo-user-00000000-0000-0000-0000-000000000000';

abstract class DemoData {
  // ── Profile ─────────────────────────────────────────────
  static final Profile profile = Profile(
    id: _kDemoUserId,
    name: 'Denis',
    age: 26,
    weight: 75,
    height: 180,
    sex: Sex.masculin,
    goal: Goal.mentin,
    activityLevel: ActivityLevel.moderatActiv,
    dailyCalorieTarget: 2100,
    proteinTarget: 150,
    carbsTarget: 210,
    fatTarget: 70,
    currentStreak: 5,
    longevityScore: 72,
    waterGoalGlasses: 8,
    mealsPerDay: 3,
    bio: 'Calora Ai demo',
    followersCount: 0,
    followingCount: 0,
  );

  // ── Meals ────────────────────────────────────────────────
  static final List<Meal> todayMeals = [
    Meal(
      id: 'demo-meal-1',
      userId: _kDemoUserId,
      mealType: 'Mic dejun',
      totalCalories: 410,
      totalProtein: 22,
      totalCarbs: 48,
      totalFat: 14,
      healthScore: 78,
      loggedAt: DateTime.now().copyWith(hour: 8, minute: 30, second: 0),
      items: [],
    ),
    Meal(
      id: 'demo-meal-2',
      userId: _kDemoUserId,
      mealType: 'Prânz',
      totalCalories: 620,
      totalProtein: 42,
      totalCarbs: 55,
      totalFat: 18,
      healthScore: 85,
      loggedAt: DateTime.now().copyWith(hour: 13, minute: 0, second: 0),
      items: [],
    ),
    Meal(
      id: 'demo-meal-3',
      userId: _kDemoUserId,
      mealType: 'Gustare',
      totalCalories: 195,
      totalProtein: 12,
      totalCarbs: 24,
      totalFat: 5,
      healthScore: 80,
      loggedAt: DateTime.now().copyWith(hour: 16, minute: 15, second: 0),
      items: [],
    ),
  ];

  // ── Calories total ───────────────────────────────────────
  static int get totalCalories =>
      todayMeals.fold(0, (sum, m) => sum + m.totalCalories);

  // ── Water ────────────────────────────────────────────────
  static const int waterGlasses = 5;

  // ── Weight ───────────────────────────────────────────────
  static final List<WeightLog> weightLogs = [
    WeightLog(
      id: 'demo-weight-1',
      userId: _kDemoUserId,
      weight: 75.0,
      loggedAt: DateTime.now(),
    ),
    WeightLog(
      id: 'demo-weight-2',
      userId: _kDemoUserId,
      weight: 75.4,
      loggedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    WeightLog(
      id: 'demo-weight-3',
      userId: _kDemoUserId,
      weight: 75.8,
      loggedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  // ── Subscription ─────────────────────────────────────────
  static const SubscriptionState subscription = SubscriptionState(
    isPremium: false,
    scansToday: 1,
  );
}
