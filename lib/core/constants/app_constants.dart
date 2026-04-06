class AppConstants {
  AppConstants._();

  // Supabase — replace with your project values
  static const String supabaseUrl = 'https://bmahypujtnzwwnzdljbd.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJtYWh5cHVqdG56d3duemRsamJkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzI5ODUzMzAsImV4cCI6MjA4ODU2MTMzMH0.u2IDjylFqkFRVhfjhniqyeJZd0-3G7yW4mU-ZHOH5co';

  // Edge Function
  static const String analyzeFoodFunction = 'analyze-food';

  // Meal types
  static const String micDejun = 'Mic dejun';
  static const String pranz = 'Prânz';
  static const String cina = 'Cină';
  static const String gustare = 'Gustare';

  static String mealTypeFromHour(int hour) {
    if (hour >= 5 && hour < 11) return micDejun;
    if (hour >= 11 && hour < 16) return pranz;
    if (hour >= 16 && hour < 21) return cina;
    return gustare;
  }

  static String greetingFromHour(int hour) {
    if (hour >= 5 && hour < 12) return 'Bună dimineața';
    if (hour >= 12 && hour < 18) return 'Bună ziua';
    return 'Bună seara';
  }

  // Health score label
  static String healthScoreLabel(int score) {
    if (score >= 7) return 'Excelent';
    if (score >= 4) return 'Bine';
    return 'De îmbunătățit';
  }

  // Streak milestones
  static const List<int> streakMilestones = [7, 14, 30, 50, 100, 365];

  // Achievement definitions
  static const Map<String, String> achievements = {
    'primul_pas': 'Primul pas',
    '7_zile': '7 zile consecutive',
    '30_zile': '30 de zile',
    '50_mese': '50 de mese loggate',
    'prima_reteta': 'Prima rețetă',
    '100_zile': '100 de zile',
  };
}
