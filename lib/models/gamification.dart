import 'package:flutter/material.dart';

class UserLevel {
  static const levels = [
    LevelTier(name: 'Beginner', minXP: 0, iconData: Icons.eco),
    LevelTier(name: 'Warrior', minXP: 500, iconData: Icons.shield),
    LevelTier(name: 'Champion', minXP: 2000, iconData: Icons.emoji_events),
    LevelTier(name: 'Legend', minXP: 5000, iconData: Icons.auto_awesome),
  ];

  static LevelTier getTier(int xp) {
    LevelTier current = levels.first;
    for (final level in levels) {
      if (xp >= level.minXP) current = level;
    }
    return current;
  }

  static LevelTier? getNextTier(int xp) {
    for (final level in levels) {
      if (xp < level.minXP) return level;
    }
    return null;
  }

  static double getProgress(int xp) {
    final current = getTier(xp);
    final next = getNextTier(xp);
    if (next == null) return 1.0;
    final range = next.minXP - current.minXP;
    final progress = xp - current.minXP;
    return (progress / range).clamp(0.0, 1.0);
  }

  /// Returns the level index (0=Beginner, 1=Warrior, 2=Champion, 3=Legend)
  static int getLevelIndex(int xp) {
    int index = 0;
    for (int i = 0; i < levels.length; i++) {
      if (xp >= levels[i].minXP) index = i;
    }
    return index;
  }
}

class LevelTier {
  final String name;
  final int minXP;
  final IconData iconData;
  const LevelTier({
    required this.name,
    required this.minXP,
    required this.iconData,
  });
}

class XPEvent {
  static const int mealLogged = 20;
  static const int aiScan = 30;
  static const int workout = 50;
  static const int streakDay = 25;
  static const int waterGoal = 15;
  static const int missionComplete = 0; // mission has its own XP
  static const int perfectDayBonus = 200;
}

// ── Mission Types & Categories ──

enum MissionType {
  scanMeals,
  drinkWater,
  stayUnderCalories,
  hitProteinTarget,
  logBreakfastEarly,
  logDinnerEarly,
  logAllMeals,
  drinkWaterEarly,
  perfectHydration,
  completeWorkout,
  maintainStreak,
  openApp3Times,
  scanNewFood,
  viewReport,
  tryRecipe,
  checkLongevity,
  allMissionsBonus,
}

enum MissionCategory { nutrition, hydration, fitness, consistency, exploration }

// ── Mission Template (pool definition) ──

class MissionTemplate {
  final String id;
  final MissionType type;
  final MissionCategory category;
  final IconData iconData;
  final String titleKey;
  final String descriptionKey;
  final int xpReward;
  final int targetCount;
  final bool weekendOnly;
  final bool weekdayOnly;
  final int minLevel; // 0=Beginner, 1=Warrior, 2=Champion, 3=Legend
  final List<String> goalAffinity; // ['slabesc', 'masa', 'mentin']

  const MissionTemplate({
    required this.id,
    required this.type,
    required this.category,
    required this.iconData,
    required this.titleKey,
    required this.descriptionKey,
    required this.xpReward,
    required this.targetCount,
    this.weekendOnly = false,
    this.weekdayOnly = false,
    this.minLevel = 0,
    this.goalAffinity = const [],
  });
}

// ── Daily Mission (runtime instance) ──

class DailyMission {
  final String id;
  final MissionType type;
  final MissionCategory category;
  final IconData iconData;
  final String titleKey;
  final String descriptionKey;
  final int xpReward;
  final int targetCount;
  final int currentCount;
  final bool completed;

  const DailyMission({
    required this.id,
    required this.type,
    required this.category,
    required this.iconData,
    required this.titleKey,
    required this.descriptionKey,
    required this.xpReward,
    required this.targetCount,
    this.currentCount = 0,
    this.completed = false,
  });

  double get progress => (currentCount / targetCount).clamp(0.0, 1.0);
  bool get isCompleted => completed || currentCount >= targetCount;
  String get progressText => '$currentCount/$targetCount';

  /// Fallback title for display (used when ARB keys are not yet set up).
  String get title => _fallbackTitles[titleKey] ?? titleKey;

  /// Fallback description for display.
  String get description => _fallbackDescriptions[descriptionKey] ?? descriptionKey;

  static const _fallbackTitles = <String, String>{
    'missionScan2Meals': 'Scaneaz\u0103 2 mese',
    'missionHitProtein': 'Atinge target proteine',
    'missionStayUnderCal': 'R\u0103m\u00e2i sub target calorii',
    'missionBreakfastEarly': 'Mic dejun \u00eenainte de 9:00',
    'missionDinnerEarly': 'Cin\u0103 \u00eenainte de 20:00',
    'missionLogAll3': 'Logheaz\u0103 toate 3 mesele',
    'missionDrink8Water': 'Bea 8 pahare de ap\u0103',
    'missionWaterEarly': 'Ap\u0103 \u00eenainte de 9:00',
    'missionPerfectHydration': 'Hidratare perfect\u0103',
    'missionCompleteWorkout': 'Completeaz\u0103 un antrenament',
    'missionMaintainStreak': 'Men\u021bine streak-ul',
    'missionOpenApp3': 'Deschide app de 3 ori',
    'missionScanNewFood': 'Scaneaz\u0103 un aliment nou',
    'missionViewReport': 'Vezi raportul zilnic',
    'missionTryRecipe': '\u00cEncearc\u0103 o re\u021bet\u0103',
    'missionCheckLongevity': 'Verific\u0103 scorul longevitate',
  };

  static const _fallbackDescriptions = <String, String>{
    'missionScan2MealsDesc': 'Folose\u0219te camera AI pentru a-\u021bi loga mesele',
    'missionHitProteinDesc': 'Atinge 80% din targetul de proteine azi',
    'missionStayUnderCalDesc': 'Nu dep\u0103\u0219i targetul zilnic de calorii',
    'missionBreakfastEarlyDesc': 'Logheaz\u0103 micul dejun \u00eenainte de ora 9',
    'missionDinnerEarlyDesc': 'Logheaz\u0103 cina \u00eenainte de ora 20',
    'missionLogAll3Desc': 'Logheaz\u0103 mic dejun, pr\u00e2nz \u0219i cin\u0103',
    'missionDrink8WaterDesc': 'R\u0103m\u00e2i hidratat pe tot parcursul zilei',
    'missionWaterEarlyDesc': 'Bea primul pahar de ap\u0103 \u00eenainte de 9:00',
    'missionPerfectHydrationDesc': 'Bea 10 pahare de ap\u0103 azi',
    'missionCompleteWorkoutDesc': 'Completeaz\u0103 un exerci\u021biu din sec\u021biunea wellness',
    'missionMaintainStreakDesc': 'Logheaz\u0103 cel pu\u021bin o mas\u0103 azi',
    'missionOpenApp3Desc': 'Deschide aplica\u021bia de 3 ori azi',
    'missionScanNewFoodDesc': 'Scaneaz\u0103 un aliment pe care nu l-ai mai \u00eencercat',
    'missionViewReportDesc': 'Verific\u0103 raportul t\u0103u s\u0103pt\u0103m\u00e2nal',
    'missionTryRecipeDesc': 'G\u0103te\u0219te o re\u021bet\u0103 din colec\u021bie',
    'missionCheckLongevityDesc': 'Verific\u0103 scorul t\u0103u de longevitate',
  };

  DailyMission copyWith({int? currentCount, bool? completed}) => DailyMission(
        id: id,
        type: type,
        category: category,
        iconData: iconData,
        titleKey: titleKey,
        descriptionKey: descriptionKey,
        xpReward: xpReward,
        targetCount: targetCount,
        currentCount: currentCount ?? this.currentCount,
        completed: completed ?? this.completed,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'category': category.name,
        'titleKey': titleKey,
        'descriptionKey': descriptionKey,
        'xpReward': xpReward,
        'targetCount': targetCount,
        'currentCount': currentCount,
        'completed': completed,
      };

  /// Resolve IconData from MissionType
  static IconData _iconForType(MissionType type) {
    return switch (type) {
      MissionType.scanMeals => Icons.camera_alt,
      MissionType.drinkWater => Icons.water_drop,
      MissionType.stayUnderCalories => Icons.check_circle,
      MissionType.hitProteinTarget => Icons.fitness_center,
      MissionType.logBreakfastEarly => Icons.free_breakfast,
      MissionType.logDinnerEarly => Icons.nightlight,
      MissionType.logAllMeals => Icons.restaurant,
      MissionType.drinkWaterEarly => Icons.water_drop,
      MissionType.perfectHydration => Icons.water_drop,
      MissionType.completeWorkout => Icons.bolt,
      MissionType.maintainStreak => Icons.local_fire_department,
      MissionType.openApp3Times => Icons.star,
      MissionType.scanNewFood => Icons.explore,
      MissionType.viewReport => Icons.menu_book,
      MissionType.tryRecipe => Icons.restaurant_menu,
      MissionType.checkLongevity => Icons.biotech,
      MissionType.allMissionsBonus => Icons.emoji_events,
    };
  }

  factory DailyMission.fromJson(Map<String, dynamic> json) {
    final type = MissionType.values.firstWhere(
      (e) => e.name == json['type'],
      orElse: () => MissionType.scanMeals,
    );
    return DailyMission(
        id: json['id'] as String,
        type: type,
        category: MissionCategory.values.firstWhere(
          (e) => e.name == json['category'],
          orElse: () => MissionCategory.nutrition,
        ),
        iconData: _iconForType(type),
        titleKey: json['titleKey'] as String,
        descriptionKey: json['descriptionKey'] as String,
        xpReward: (json['xpReward'] as num).toInt(),
        targetCount: (json['targetCount'] as num).toInt(),
        currentCount: (json['currentCount'] as num?)?.toInt() ?? 0,
        completed: json['completed'] as bool? ?? false,
      );
  }
}

// ── Mission Pool (static selection logic) ──

class MissionPool {
  static const List<MissionTemplate> allMissions = [
    // ── NUTRITION ──
    MissionTemplate(
      id: 'scan_2_meals',
      type: MissionType.scanMeals,
      category: MissionCategory.nutrition,
      iconData: Icons.camera_alt,
      titleKey: 'missionScan2Meals',
      descriptionKey: 'missionScan2MealsDesc',
      xpReward: 50,
      targetCount: 2,
      goalAffinity: ['slabesc', 'masa', 'mentin'],
    ),
    MissionTemplate(
      id: 'hit_protein_80',
      type: MissionType.hitProteinTarget,
      category: MissionCategory.nutrition,
      iconData: Icons.fitness_center,
      titleKey: 'missionHitProtein',
      descriptionKey: 'missionHitProteinDesc',
      xpReward: 90,
      targetCount: 1,
      goalAffinity: ['masa'],
    ),
    MissionTemplate(
      id: 'stay_under_cal',
      type: MissionType.stayUnderCalories,
      category: MissionCategory.nutrition,
      iconData: Icons.check_circle,
      titleKey: 'missionStayUnderCal',
      descriptionKey: 'missionStayUnderCalDesc',
      xpReward: 100,
      targetCount: 1,
      goalAffinity: ['slabesc'],
    ),
    MissionTemplate(
      id: 'breakfast_early',
      type: MissionType.logBreakfastEarly,
      category: MissionCategory.nutrition,
      iconData: Icons.free_breakfast,
      titleKey: 'missionBreakfastEarly',
      descriptionKey: 'missionBreakfastEarlyDesc',
      xpReward: 40,
      targetCount: 1,
      weekdayOnly: true,
    ),
    MissionTemplate(
      id: 'dinner_early',
      type: MissionType.logDinnerEarly,
      category: MissionCategory.nutrition,
      iconData: Icons.nightlight,
      titleKey: 'missionDinnerEarly',
      descriptionKey: 'missionDinnerEarlyDesc',
      xpReward: 45,
      targetCount: 1,
    ),
    MissionTemplate(
      id: 'log_all_3_meals',
      type: MissionType.logAllMeals,
      category: MissionCategory.nutrition,
      iconData: Icons.restaurant,
      titleKey: 'missionLogAll3',
      descriptionKey: 'missionLogAll3Desc',
      xpReward: 80,
      targetCount: 3,
    ),

    // ── HYDRATION ──
    MissionTemplate(
      id: 'drink_8_water',
      type: MissionType.drinkWater,
      category: MissionCategory.hydration,
      iconData: Icons.water_drop,
      titleKey: 'missionDrink8Water',
      descriptionKey: 'missionDrink8WaterDesc',
      xpReward: 30,
      targetCount: 8,
    ),
    MissionTemplate(
      id: 'water_before_9',
      type: MissionType.drinkWaterEarly,
      category: MissionCategory.hydration,
      iconData: Icons.water_drop,
      titleKey: 'missionWaterEarly',
      descriptionKey: 'missionWaterEarlyDesc',
      xpReward: 20,
      targetCount: 1,
    ),
    MissionTemplate(
      id: 'perfect_hydration',
      type: MissionType.perfectHydration,
      category: MissionCategory.hydration,
      iconData: Icons.water_drop,
      titleKey: 'missionPerfectHydration',
      descriptionKey: 'missionPerfectHydrationDesc',
      xpReward: 50,
      targetCount: 10,
      minLevel: 1,
    ),

    // ── FITNESS ──
    MissionTemplate(
      id: 'complete_workout',
      type: MissionType.completeWorkout,
      category: MissionCategory.fitness,
      iconData: Icons.bolt,
      titleKey: 'missionCompleteWorkout',
      descriptionKey: 'missionCompleteWorkoutDesc',
      xpReward: 150,
      targetCount: 1,
      minLevel: 1,
    ),

    // ── CONSISTENCY ──
    MissionTemplate(
      id: 'maintain_streak',
      type: MissionType.maintainStreak,
      category: MissionCategory.consistency,
      iconData: Icons.local_fire_department,
      titleKey: 'missionMaintainStreak',
      descriptionKey: 'missionMaintainStreakDesc',
      xpReward: 25,
      targetCount: 1,
    ),
    MissionTemplate(
      id: 'open_app_3',
      type: MissionType.openApp3Times,
      category: MissionCategory.consistency,
      iconData: Icons.star,
      titleKey: 'missionOpenApp3',
      descriptionKey: 'missionOpenApp3Desc',
      xpReward: 30,
      targetCount: 3,
    ),

    // ── EXPLORATION ──
    MissionTemplate(
      id: 'scan_new_food',
      type: MissionType.scanNewFood,
      category: MissionCategory.exploration,
      iconData: Icons.explore,
      titleKey: 'missionScanNewFood',
      descriptionKey: 'missionScanNewFoodDesc',
      xpReward: 70,
      targetCount: 1,
      minLevel: 1,
    ),
    MissionTemplate(
      id: 'view_report',
      type: MissionType.viewReport,
      category: MissionCategory.exploration,
      iconData: Icons.menu_book,
      titleKey: 'missionViewReport',
      descriptionKey: 'missionViewReportDesc',
      xpReward: 20,
      targetCount: 1,
    ),
    MissionTemplate(
      id: 'try_recipe',
      type: MissionType.tryRecipe,
      category: MissionCategory.exploration,
      iconData: Icons.restaurant_menu,
      titleKey: 'missionTryRecipe',
      descriptionKey: 'missionTryRecipeDesc',
      xpReward: 60,
      targetCount: 1,
    ),
    MissionTemplate(
      id: 'check_longevity',
      type: MissionType.checkLongevity,
      category: MissionCategory.exploration,
      iconData: Icons.biotech,
      titleKey: 'missionCheckLongevity',
      descriptionKey: 'missionCheckLongevityDesc',
      xpReward: 15,
      targetCount: 1,
      weekendOnly: true,
    ),
  ];

  /// Select 3 missions for today based on user context.
  static List<DailyMission> generateForToday({
    required String userGoal,
    required int userLevel, // 0-3
    required List<String>? yesterdayMissionIds,
  }) {
    final now = DateTime.now();
    final isWeekend =
        now.weekday == DateTime.saturday || now.weekday == DateTime.sunday;

    // Filter eligible missions
    var eligible = allMissions.where((m) {
      if (m.minLevel > userLevel) return false;
      if (m.weekendOnly && !isWeekend) return false;
      if (m.weekdayOnly && isWeekend) return false;
      // Don't repeat yesterday's missions
      if (yesterdayMissionIds != null &&
          yesterdayMissionIds.contains(m.id)) {
        return false;
      }
      return true;
    }).toList();

    // Sort by goal affinity (prefer missions matching user's goal)
    eligible.sort((a, b) {
      final aAffinity = a.goalAffinity.contains(userGoal) ? 0 : 1;
      final bAffinity = b.goalAffinity.contains(userGoal) ? 0 : 1;
      return aAffinity.compareTo(bAffinity);
    });

    // Ensure category diversity: pick from different categories
    final selected = <DailyMission>[];
    final usedCategories = <MissionCategory>{};

    // Use day of year as seed for deterministic but daily-changing selection
    final seed = now.year * 1000 + now.month * 100 + now.day;
    final pseudoRandom = List.generate(
      eligible.length,
      (i) => (seed * 31 + i * 17) % 97,
    );

    // Sort eligible by pseudo-random to add variety
    final indexed = List.generate(eligible.length, (i) => i);
    indexed.sort((a, b) => pseudoRandom[a].compareTo(pseudoRandom[b]));

    // First pass: pick from different categories
    for (final idx in indexed) {
      if (selected.length >= 3) break;
      final template = eligible[idx];
      if (!usedCategories.contains(template.category)) {
        usedCategories.add(template.category);
        selected.add(_templateToMission(template));
      }
    }

    // Fill remaining if needed (allow same category)
    if (selected.length < 3) {
      for (final idx in indexed) {
        if (selected.length >= 3) break;
        final template = eligible[idx];
        if (!selected.any((s) => s.id == template.id)) {
          selected.add(_templateToMission(template));
        }
      }
    }

    return selected;
  }

  static DailyMission _templateToMission(MissionTemplate template) {
    return DailyMission(
      id: template.id,
      type: template.type,
      category: template.category,
      iconData: template.iconData,
      titleKey: template.titleKey,
      descriptionKey: template.descriptionKey,
      xpReward: template.xpReward,
      targetCount: template.targetCount,
    );
  }
}
