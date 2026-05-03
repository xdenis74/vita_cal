// ─────────────────────────────────────────────────────────────────────────────
// DEMO MODE overrides — wired into ProviderScope only when
// --dart-define=DEMO_MODE=true. Zero production impact.
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/core/utils/longevity_calculator.dart';
import 'package:vita_cal/demo/demo_data.dart';
import 'package:vita_cal/models/meal.dart';
import 'package:vita_cal/models/profile.dart';
import 'package:vita_cal/models/weight_log.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/providers/subscription_provider.dart';

// ── Stub notifiers ────────────────────────────────────────────────────────────

class _DemoProfileNotifier extends ProfileNotifier {
  @override
  Future<Profile?> build() async => DemoData.profile;

  @override
  Future<void> saveProfile(Profile profile) async {}

  @override
  Future<void> updateProfile(Profile profile) async {}

  @override
  void refresh() {}
}

class _DemoTodayMealsNotifier extends TodayMealsNotifier {
  @override
  Future<List<Meal>> build() async => DemoData.todayMeals;

  @override
  Future<void> addMeal(Meal meal) async {}

  @override
  Future<void> removeMeal(String mealId) async {}

  @override
  void refresh() {}
}

class _DemoTodayWaterNotifier extends TodayWaterNotifier {
  @override
  Future<int> build() async => DemoData.waterGlasses;

  @override
  Future<void> updateGlasses(int glasses) async {}
}

class _DemoSubscriptionNotifier extends SubscriptionNotifier {
  @override
  Future<SubscriptionState> build() async => DemoData.subscription;

  @override
  Future<void> incrementScanCount() async {}
}

// ── Overrides list ────────────────────────────────────────────────────────────

List<Override> get demoOverrides => [
  currentUserIdProvider.overrideWithValue(DemoData.profile.id),
  profileProvider.overrideWith(_DemoProfileNotifier.new),
  todayMealsProvider.overrideWith(_DemoTodayMealsNotifier.new),
  todayWaterProvider.overrideWith(_DemoTodayWaterNotifier.new),
  weightLogsProvider.overrideWith(
    (ref) => Future<List<WeightLog>>.value(DemoData.weightLogs),
  ),
  subscriptionProvider.overrideWith(_DemoSubscriptionNotifier.new),
  longevityScoreProvider.overrideWith(
    (ref) => Future.value(LongevityResult.empty),
  ),
];
