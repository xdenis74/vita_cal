import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';

enum RewardType { surpriseInsight, mysteryBadge, longevityMilestone }

class VariableRewardsService {
  static const _scanCounterKey = 'vr_scan_counter';
  static const _nextInsightAtKey = 'vr_next_insight_at';
  static const _nextBadgeAtKey = 'vr_next_badge_at';
  static const _lastInsightIndexKey = 'vr_last_insight_index';
  static const _lastLongevityMilestoneKey = 'vr_last_longevity_milestone';

  final Random _random = Random();

  // SURPRISE INSIGHTS - triggered every N scans where N = random(5-9)
  static const List<String> insightPool = [
    "E\u0219ti \u00een top 20% utilizatori azi la proteine!",
    "7 zile consecutive de tracking cresc scorul de longevitate!",
    "Ai consumat omega-3 de 3 ori s\u0103pt\u0103m\u00e2na asta \u2014 risc inflama\u021bie -18%",
    "Media ta caloric\u0103 e perfect\u0103 pentru obiectivul t\u0103u!",
    "Diversitate alimentar\u0103 excelent\u0103 aceast\u0103 s\u0103pt\u0103m\u00e2n\u0103!",
    "La ritmul actual, progresezi excelent spre obiectiv!",
    "S\u0103pt\u0103m\u00e2na aceasta ai b\u0103tut recordul personal de proteine!",
    "Streak-ul t\u0103u te plaseaz\u0103 \u00een top 15% utilizatori globali!",
    "Ai descoperit alimente noi luna aceasta \u2014 Explorer spirit!",
    "Hidratarea ta din aceast\u0103 s\u0103pt\u0103m\u00e2n\u0103 e cu 23% mai bun\u0103 dec\u00e2t media",
    "Energia ta estimat\u0103 bazat\u0103 pe macros: OPTIM\u0102 azi!",
    "Combina\u021bia de alimente de azi are un scor anti-inflamator excelent!",
  ];

  // MYSTERY BADGES
  static const List<Map<String, String>> mysteryBadges = [
    {
      'id': 'lucky_scan',
      'name': 'Lucky Scan',
      'desc': 'Deblocat aleatoriu \u2014 norocul e de partea ta!',
    },
    {
      'id': 'night_owl',
      'name': 'Night Owl',
      'desc': 'Scanare dup\u0103 22:00 \u2014 vigilent \u0219i noaptea!',
    },
    {
      'id': 'early_bird',
      'name': 'Early Bird',
      'desc': 'Scanare \u00eenainte de 08:00 \u2014 diminea\u021b\u0103 productiv\u0103!',
    },
    {
      'id': 'quick_logger',
      'name': 'Quick Logger',
      'desc': 'Confirmare \u00een sub 5 secunde \u2014 rapiditate!',
    },
    {
      'id': 'comeback',
      'name': 'Comeback',
      'desc': 'Prima scanare dup\u0103 o pauz\u0103 \u2014 ai revenit mai puternic!',
    },
  ];

  /// Called after each scan. Returns the reward to show (if any).
  Future<VariableReward?> onScanCompleted({
    required DateTime scanTime,
    required Duration confirmDuration,
    required int daysSinceLastScan,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    int scanCounter = prefs.getInt(_scanCounterKey) ?? 0;
    scanCounter++;
    await prefs.setInt(_scanCounterKey, scanCounter);

    // Check for mystery badge first (rarer)
    int nextBadgeAt = prefs.getInt(_nextBadgeAtKey) ?? _randomBetween(12, 18);
    if (scanCounter >= nextBadgeAt) {
      // Reset counter with new random target
      await prefs.setInt(
        _nextBadgeAtKey,
        scanCounter + _randomBetween(12, 18),
      );

      // Determine which mystery badge
      String badgeId = 'lucky_scan'; // default
      if (scanTime.hour >= 22) {
        badgeId = 'night_owl';
      } else if (scanTime.hour < 8) {
        badgeId = 'early_bird';
      } else if (confirmDuration.inSeconds < 5) {
        badgeId = 'quick_logger';
      } else if (daysSinceLastScan >= 3) {
        badgeId = 'comeback';
      }

      final badge = mysteryBadges.firstWhere(
        (b) => b['id'] == badgeId,
        orElse: () => mysteryBadges.first,
      );

      return VariableReward(
        type: RewardType.mysteryBadge,
        title: 'Badge Nou Deblocat!',
        message: badge['name'] ?? '',
        description: badge['desc'] ?? '',
        xpReward: 100,
      );
    }

    // Check for surprise insight
    int nextInsightAt =
        prefs.getInt(_nextInsightAtKey) ?? _randomBetween(5, 9);
    if (scanCounter >= nextInsightAt) {
      await prefs.setInt(
        _nextInsightAtKey,
        scanCounter + _randomBetween(5, 9),
      );

      int lastIndex = prefs.getInt(_lastInsightIndexKey) ?? -1;
      int newIndex;
      do {
        newIndex = _random.nextInt(insightPool.length);
      } while (newIndex == lastIndex && insightPool.length > 1);
      await prefs.setInt(_lastInsightIndexKey, newIndex);

      return VariableReward(
        type: RewardType.surpriseInsight,
        title: 'Insight Surpriz\u0103',
        message: insightPool[newIndex],
        description: '',
        xpReward: 0,
      );
    }

    return null; // No reward this time
  }

  /// Check if longevity score crossed a milestone (multiple of 5)
  Future<VariableReward?> checkLongevityMilestone(int currentScore) async {
    final prefs = await SharedPreferences.getInstance();
    final lastMilestone = prefs.getInt(_lastLongevityMilestoneKey) ?? 50;

    // Find the current milestone (nearest lower multiple of 5)
    final currentMilestone = (currentScore ~/ 5) * 5;

    if (currentMilestone > lastMilestone && currentMilestone > 50) {
      await prefs.setInt(_lastLongevityMilestoneKey, currentMilestone);
      return VariableReward(
        type: RewardType.longevityMilestone,
        title: 'Longevity Score nou: $currentScore/100!',
        message: 'Scorul tau de longevitate creste constant!',
        description: 'Continu\u0103 tot a\u0219a pentru o via\u021b\u0103 mai lung\u0103 \u0219i s\u0103n\u0103toas\u0103.',
        xpReward: 50,
      );
    }
    return null;
  }

  int _randomBetween(int min, int max) => min + _random.nextInt(max - min + 1);
}

class VariableReward {
  final RewardType type;
  final String title;
  final String message;
  final String description;
  final int xpReward;

  const VariableReward({
    required this.type,
    required this.title,
    required this.message,
    required this.description,
    this.xpReward = 0,
  });
}
