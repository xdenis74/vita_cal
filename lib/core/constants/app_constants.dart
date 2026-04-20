class AppConstants {
  AppConstants._();

  // Supabase — replace with your project values
  static const String supabaseUrl = 'https://bmahypujtnzwwnzdljbd.supabase.co';
  static const String supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJtYWh5cHVqdG56d3duemRsamJkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzI5ODUzMzAsImV4cCI6MjA4ODU2MTMzMH0.u2IDjylFqkFRVhfjhniqyeJZd0-3G7yW4mU-ZHOH5co';

  // Edge Function
  static const String analyzeFoodFunction = 'analyze-food';

  // Meal types
  static const String micDejun = 'Mic dejun';
  static const String pranz = 'Prânz';
  static const String cina = 'Cină';
  static const String gustare = 'Gustare';

  static const String breakfast = 'Breakfast';
  static const String lunch = 'Lunch';
  static const String dinner = 'Dinner';
  static const String snack = 'Snack';

  static String mealTypeFromHour(int hour, {bool isRo = true}) {
    if (hour >= 5 && hour < 11) return isRo ? micDejun : breakfast;
    if (hour >= 11 && hour < 16) return isRo ? pranz : lunch;
    if (hour >= 16 && hour < 21) return isRo ? cina : dinner;
    return isRo ? gustare : snack;
  }

  static String greetingFromHour(int hour, {bool isRo = true}) {
    if (hour >= 5 && hour < 12) return isRo ? 'Bună dimineața' : 'Good morning';
    if (hour >= 12 && hour < 18) return isRo ? 'Bună ziua' : 'Good afternoon';
    return isRo ? 'Bună seara' : 'Good evening';
  }

  // Health score label
  static String healthScoreLabel(int score, {bool isRo = true}) {
    if (score >= 7) return isRo ? 'Excelent' : 'Excellent';
    if (score >= 4) return isRo ? 'Bine' : 'Good';
    return isRo ? 'De îmbunătățit' : 'Needs improvement';
  }

  // Streak milestones
  static const List<int> streakMilestones = [7, 14, 30, 50, 100, 365];

  // Achievement definitions
  static const Map<String, String> achievementsRo = {
    'primul_pas': 'Primul pas',
    '7_zile': '7 zile consecutive',
    '30_zile': '30 de zile',
    '50_mese': '50 de mese loggate',
    'prima_reteta': 'Prima rețetă',
    '100_zile': '100 de zile',
  };

  static const Map<String, String> achievementsEn = {
    'primul_pas': 'First step',
    '7_zile': '7 consecutive days',
    '30_zile': '30 days',
    '50_mese': '50 meals logged',
    'prima_reteta': 'First recipe',
    '100_zile': '100 days',
  };

  static Map<String, String> achievements({bool isRo = true}) =>
      isRo ? achievementsRo : achievementsEn;
}
