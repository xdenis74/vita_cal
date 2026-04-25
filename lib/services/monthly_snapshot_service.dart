import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MonthlySnapshot {
  final String headline;
  final List<TopFood> topFoods;
  final List<Improvement> improvements;
  final MonthlyStats stats;
  final String motivationalMessage;
  final String nextMonthGoal;
  final int longevityScore;
  final DateTime generatedAt;

  const MonthlySnapshot({
    required this.headline,
    required this.topFoods,
    required this.improvements,
    required this.stats,
    required this.motivationalMessage,
    required this.nextMonthGoal,
    required this.longevityScore,
    required this.generatedAt,
  });

  factory MonthlySnapshot.fromJson(Map<String, dynamic> json) {
    return MonthlySnapshot(
      headline: json['headline'] as String? ?? '',
      topFoods:
          (json['top_foods'] as List?)
              ?.map((f) => TopFood.fromJson(f as Map<String, dynamic>))
              .toList() ??
          [],
      improvements:
          (json['improvements'] as List?)
              ?.map((i) => Improvement.fromJson(i as Map<String, dynamic>))
              .toList() ??
          [],
      stats: MonthlyStats.fromJson(
        json['stats'] as Map<String, dynamic>? ?? {},
      ),
      motivationalMessage: json['motivational_message'] as String? ?? '',
      nextMonthGoal: json['next_month_goal'] as String? ?? '',
      longevityScore: (json['longevity_score'] as num?)?.toInt() ?? 0,
      generatedAt: json['generated_at'] != null
          ? DateTime.parse(json['generated_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
    'headline': headline,
    'top_foods': topFoods.map((f) => f.toJson()).toList(),
    'improvements': improvements.map((i) => i.toJson()).toList(),
    'stats': stats.toJson(),
    'motivational_message': motivationalMessage,
    'next_month_goal': nextMonthGoal,
    'longevity_score': longevityScore,
    'generated_at': generatedAt.toIso8601String(),
  };
}

class TopFood {
  final String emoji;
  final String name;
  final int count;
  final String benefit;

  TopFood({
    required this.emoji,
    required this.name,
    required this.count,
    required this.benefit,
  });

  factory TopFood.fromJson(Map<String, dynamic> json) => TopFood(
    emoji: json['emoji'] as String? ?? '',
    name: json['name'] as String? ?? '',
    count: (json['count'] as num?)?.toInt() ?? 0,
    benefit: json['benefit'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'emoji': emoji,
    'name': name,
    'count': count,
    'benefit': benefit,
  };
}

class Improvement {
  final String area;
  final String detail;

  Improvement({required this.area, required this.detail});

  factory Improvement.fromJson(Map<String, dynamic> json) => Improvement(
    area: json['area'] as String? ?? '',
    detail: json['detail'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {'area': area, 'detail': detail};
}

class MonthlyStats {
  final int totalMeals;
  final int streakDays;
  final int avgCalories;
  final int missionsCompleted;
  final int badgesEarned;

  MonthlyStats({
    this.totalMeals = 0,
    this.streakDays = 0,
    this.avgCalories = 0,
    this.missionsCompleted = 0,
    this.badgesEarned = 0,
  });

  factory MonthlyStats.fromJson(Map<String, dynamic> json) => MonthlyStats(
    totalMeals: (json['total_meals'] as num?)?.toInt() ?? 0,
    streakDays: (json['streak_days'] as num?)?.toInt() ?? 0,
    avgCalories: (json['avg_calories'] as num?)?.toInt() ?? 0,
    missionsCompleted: (json['missions_completed'] as num?)?.toInt() ?? 0,
    badgesEarned: (json['badges_earned'] as num?)?.toInt() ?? 0,
  );

  Map<String, dynamic> toJson() => {
    'total_meals': totalMeals,
    'streak_days': streakDays,
    'avg_calories': avgCalories,
    'missions_completed': missionsCompleted,
    'badges_earned': badgesEarned,
  };
}

class MonthlySnapshotService {
  final SupabaseClient _supabase;

  MonthlySnapshotService(this._supabase);

  /// Get snapshot for a specific month, or return null if not exists
  Future<MonthlySnapshot?> getSnapshot(
    String userId,
    int year,
    int month,
  ) async {
    try {
      final monthStr = '$year-${month.toString().padLeft(2, '0')}';
      final response = await _supabase
          .from('monthly_snapshots')
          .select('snapshot_data')
          .eq('user_id', userId)
          .eq('month', monthStr)
          .maybeSingle();

      if (response != null && response['snapshot_data'] != null) {
        return MonthlySnapshot.fromJson(
          response['snapshot_data'] as Map<String, dynamic>,
        );
      }
      return null;
    } catch (e) {
      if (kDebugMode) debugPrint('[MonthlySnapshotService] fetch error: $e');
      return null;
    }
  }

  /// Generate snapshot from user's data for previous month
  Future<MonthlySnapshot> generateSnapshot(String userId) async {
    final now = DateTime.now();
    final prevMonth = DateTime(now.year, now.month - 1, 1);
    final prevMonthEnd = DateTime(now.year, now.month, 0);

    // Fetch meals from last month
    final meals = await _supabase
        .from('meals')
        .select(
          'total_calories, total_protein, total_carbs, total_fat, meal_items!inner(name), logged_at',
        )
        .eq('user_id', userId)
        .gte('logged_at', prevMonth.toIso8601String())
        .lte('logged_at', prevMonthEnd.toIso8601String())
        .order('logged_at');

    final totalMeals = (meals as List).length;

    // Calculate avg calories
    int totalCal = 0;
    final foodCounts = <String, int>{};
    for (final meal in meals) {
      totalCal += (meal['total_calories'] as num?)?.toInt() ?? 0;
      final items = meal['meal_items'] as List?;
      if (items != null) {
        for (final item in items) {
          final name = item['name'] as String? ?? '';
          foodCounts[name] = (foodCounts[name] ?? 0) + 1;
        }
      }
    }
    final avgCal = totalMeals > 0 ? totalCal ~/ totalMeals : 0;

    // Get profile for age
    final profile = await _supabase
        .from('profiles')
        .select('name, current_streak, longevity_score')
        .eq('id', userId)
        .maybeSingle();

    final userName = profile?['name'] as String? ?? 'User';
    final streak = (profile?['current_streak'] as num?)?.toInt() ?? 0;
    final longevityScore = (profile?['longevity_score'] as num?)?.toInt() ?? 50;

    // Top foods
    final sortedFoods = foodCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final topFoods = sortedFoods
        .take(3)
        .map(
          (e) => TopFood(
            emoji: _getFoodEmoji(e.key),
            name: e.key,
            count: e.value,
            benefit: _getFoodBenefit(e.key),
          ),
        )
        .toList();

    // Fetch water data
    final waterLogs = await _supabase
        .from('water_logs')
        .select('glasses')
        .eq('user_id', userId)
        .gte('log_date', prevMonth.toIso8601String())
        .lte('log_date', prevMonthEnd.toIso8601String());

    final waterDays = (waterLogs as List).length;
    final avgWater = waterDays > 0
        ? (waterLogs.fold<int>(
                    0,
                    (sum, w) => sum + ((w['glasses'] as num?)?.toInt() ?? 0),
                  ) /
                  waterDays)
              .round()
        : 0;

    // Generate improvements
    final improvements = <Improvement>[];
    if (avgWater < 8) {
      improvements.add(
        Improvement(
          area: 'Hidratare',
          detail:
              'Media $avgWater pahare/zi vs. target 8 (${(avgWater / 8 * 100).round()}%)',
        ),
      );
    }
    if (totalMeals < 20) {
      improvements.add(
        Improvement(
          area: 'Consistenta logging',
          detail: '$totalMeals mese logate -- incearca mai mult luna viitoare',
        ),
      );
    }

    const months = [
      '',
      'ianuarie',
      'februarie',
      'martie',
      'aprilie',
      'mai',
      'iunie',
      'iulie',
      'august',
      'septembrie',
      'octombrie',
      'noiembrie',
      'decembrie',
    ];
    final monthName = months[prevMonth.month];

    final snapshot = MonthlySnapshot(
      headline:
          '$userName, luna $monthName a fost productiva! Iata ce ai realizat:',
      topFoods: topFoods,
      improvements: improvements.take(3).toList(),
      stats: MonthlyStats(
        totalMeals: totalMeals,
        streakDays: streak,
        avgCalories: avgCal,
      ),
      motivationalMessage:
          'Continua pe acest drum! Fiecare masa logata te aduce mai aproape de obiectivul tau.',
      nextMonthGoal: avgWater < 8
          ? 'Luna ${months[now.month]}: incearca sa ajungi la ${avgWater + 1} pahare apa/zi'
          : 'Luna ${months[now.month]}: mentine ritmul excelent!',
      longevityScore: longevityScore,
      generatedAt: DateTime.now(),
    );

    // Save to Supabase
    final monthStr =
        '${prevMonth.year}-${prevMonth.month.toString().padLeft(2, '0')}';
    try {
      await _supabase.from('monthly_snapshots').upsert({
        'user_id': userId,
        'month': monthStr,
        'snapshot_data': snapshot.toJson(),
        'generated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      if (kDebugMode) debugPrint('[MonthlySnapshotService] save error: $e');
    }

    return snapshot;
  }

  String _getFoodEmoji(String foodName) {
    // Emojis removed - using Icon widgets in UI instead
    return '';
  }

  String _getFoodBenefit(String foodName) {
    final lower = foodName.toLowerCase();
    if (lower.contains('somon') || lower.contains('salmon')) {
      return 'Omega-3 excelent';
    }
    if (lower.contains('spanac') || lower.contains('spinach')) {
      return 'Antioxidanti puternici';
    }
    if (lower.contains('afine') || lower.contains('blueberr')) {
      return 'Flavonoide benefice';
    }
    if (lower.contains('broccoli')) return 'Sulforafan anti-cancer';
    if (lower.contains('ou') || lower.contains('egg')) {
      return 'Proteina completa';
    }
    return 'Nutrienti benefici';
  }
}
