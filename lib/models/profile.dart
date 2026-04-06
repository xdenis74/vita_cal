import '../core/utils/calorie_calculator.dart';

class Profile {
  final String id;
  final String name;
  final int age;
  final double weight;
  final double height;
  final Sex sex;
  final Goal goal;
  final ActivityLevel activityLevel;
  final int dailyCalorieTarget;
  final int proteinTarget;
  final int carbsTarget;
  final int fatTarget;
  final int currentStreak;
  final int longevityScore;
  final String? avatarUrl;
  final String dietaryPreference;
  final int waterGoalGlasses;
  final int mealsPerDay;
  final String bio;
  final int followersCount;
  final int followingCount;

  const Profile({
    required this.id,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
    required this.sex,
    required this.goal,
    required this.activityLevel,
    required this.dailyCalorieTarget,
    required this.proteinTarget,
    required this.carbsTarget,
    required this.fatTarget,
    this.currentStreak = 0,
    this.longevityScore = 50,
    this.avatarUrl,
    this.dietaryPreference = 'none',
    this.waterGoalGlasses = 8,
    this.mealsPerDay = 3,
    this.bio = '',
    this.followersCount = 0,
    this.followingCount = 0,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      age: (json['age'] as num?)?.toInt() ?? 25,
      weight: (json['weight'] as num?)?.toDouble() ?? 70,
      height: (json['height'] as num?)?.toDouble() ?? 170,
      sex: _parseSex(json['sex'] as String?),
      goal: _parseGoal(json['goal'] as String?),
      activityLevel: _parseActivity(json['activity_level'] as String?),
      dailyCalorieTarget: (json['daily_calorie_target'] as num?)?.toInt() ?? 2000,
      proteinTarget: (json['protein_target'] as num?)?.toInt() ?? 150,
      carbsTarget: (json['carbs_target'] as num?)?.toInt() ?? 200,
      fatTarget: (json['fat_target'] as num?)?.toInt() ?? 65,
      currentStreak: (json['current_streak'] as num?)?.toInt() ?? 0,
      longevityScore: (json['longevity_score'] as num?)?.toInt() ?? 50,
      avatarUrl: json['avatar_url'] as String?,
      dietaryPreference: json['dietary_preference'] as String? ?? 'none',
      waterGoalGlasses: (json['water_goal_glasses'] as num?)?.toInt() ?? 8,
      mealsPerDay: (json['meals_per_day'] as num?)?.toInt() ?? 3,
      bio: json['bio'] as String? ?? '',
      followersCount: (json['followers_count'] as num?)?.toInt() ?? 0,
      followingCount: (json['following_count'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'age': age,
        'weight': weight,
        'height': height,
        'sex': sex.name,
        'goal': goal.name,
        'activity_level': activityLevel.name,
        'daily_calorie_target': dailyCalorieTarget,
        'protein_target': proteinTarget,
        'carbs_target': carbsTarget,
        'fat_target': fatTarget,
        'current_streak': currentStreak,
        'longevity_score': longevityScore,
        if (avatarUrl != null) 'avatar_url': avatarUrl,
        'dietary_preference': dietaryPreference,
        'water_goal_glasses': waterGoalGlasses,
        'meals_per_day': mealsPerDay,
        'bio': bio,
      };

  Profile copyWith({
    String? name,
    int? age,
    double? weight,
    double? height,
    Sex? sex,
    Goal? goal,
    ActivityLevel? activityLevel,
    int? dailyCalorieTarget,
    int? proteinTarget,
    int? carbsTarget,
    int? fatTarget,
    int? currentStreak,
    int? longevityScore,
    String? avatarUrl,
    String? dietaryPreference,
    int? waterGoalGlasses,
    int? mealsPerDay,
    String? bio,
    int? followersCount,
    int? followingCount,
  }) {
    return Profile(
      id: id,
      name: name ?? this.name,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      sex: sex ?? this.sex,
      goal: goal ?? this.goal,
      activityLevel: activityLevel ?? this.activityLevel,
      dailyCalorieTarget: dailyCalorieTarget ?? this.dailyCalorieTarget,
      proteinTarget: proteinTarget ?? this.proteinTarget,
      carbsTarget: carbsTarget ?? this.carbsTarget,
      fatTarget: fatTarget ?? this.fatTarget,
      currentStreak: currentStreak ?? this.currentStreak,
      longevityScore: longevityScore ?? this.longevityScore,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      dietaryPreference: dietaryPreference ?? this.dietaryPreference,
      waterGoalGlasses: waterGoalGlasses ?? this.waterGoalGlasses,
      mealsPerDay: mealsPerDay ?? this.mealsPerDay,
      bio: bio ?? this.bio,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
    );
  }

  static Sex _parseSex(String? value) {
    if (value == 'feminin') return Sex.feminin;
    return Sex.masculin;
  }

  static Goal _parseGoal(String? value) {
    return Goal.values.firstWhere(
      (g) => g.name == value,
      orElse: () => Goal.mentin,
    );
  }

  static ActivityLevel _parseActivity(String? value) {
    return ActivityLevel.values.firstWhere(
      (a) => a.name == value,
      orElse: () => ActivityLevel.moderatActiv,
    );
  }
}
