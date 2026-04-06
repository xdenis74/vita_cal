import 'package:flutter/material.dart';
import '../core/utils/calorie_calculator.dart';

class WellnessExercise {
  final String id;
  final String name;
  final IconData icon;
  final String description;
  final List<Goal> targetGoals;
  bool isCompleted;

  WellnessExercise({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    required this.targetGoals,
    this.isCompleted = false,
  });

  static List<WellnessExercise> allExercises() => [
        WellnessExercise(
          id: 'stretching',
          name: 'Stretching dimineață',
          icon: Icons.wb_twilight,
          description: '10 minute de stretching pentru flexibilitate și energie.',
          targetGoals: [Goal.longevitate, Goal.mentin, Goal.remodelare],
        ),
        WellnessExercise(
          id: 'genuflexiuni',
          name: 'Genuflexiuni',
          icon: Icons.fitness_center,
          description: '3 seturi × 15 repetări. Baza unui corp puternic.',
          targetGoals: [Goal.remodelare, Goal.masa, Goal.performanta, Goal.slabesc],
        ),
        WellnessExercise(
          id: 'glute_bridge',
          name: 'Glute Bridge',
          icon: Icons.accessibility_new,
          description: '3 seturi × 20 repetări. Excelent pentru remodelare.',
          targetGoals: [Goal.remodelare],
        ),
        WellnessExercise(
          id: 'plank',
          name: 'Plank',
          icon: Icons.fitness_center,
          description: '3 × 45 secunde. Core puternic = postură elegantă.',
          targetGoals: [Goal.longevitate, Goal.masa, Goal.performanta, Goal.remodelare],
        ),
        WellnessExercise(
          id: 'mers_dupa_masa',
          name: 'Mers după masă',
          icon: Icons.directions_walk,
          description: '15 minute mers ușor. Reduce glicemia cu 30%.',
          targetGoals: Goal.values.toList(),
        ),
        WellnessExercise(
          id: 'respiratie',
          name: 'Respirație 4-7-8',
          icon: Icons.self_improvement,
          description: 'Inspiră 4s, ține 7s, expiră 8s. Reduce stresul.',
          targetGoals: [Goal.longevitate, Goal.mentin],
        ),
      ];

  static List<WellnessExercise> forGoal(Goal goal) {
    return allExercises()
        .where((e) => e.targetGoals.contains(goal))
        .toList();
  }
}

class LongevityTip {
  final String title;
  final String description;
  final IconData icon;
  final String studyTitle;
  final String studyAuthors;
  final String studyJournal;
  final int studyYear;
  final String studyDoi;
  final String studySummary;

  const LongevityTip({
    required this.title,
    required this.description,
    required this.icon,
    required this.studyTitle,
    required this.studyAuthors,
    required this.studyJournal,
    required this.studyYear,
    required this.studyDoi,
    required this.studySummary,
  });

  static const List<LongevityTip> all = [
    LongevityTip(
      icon: Icons.water_drop,
      title: 'Hidratare matinala',
      description: 'Un pahar de apa dimineata activeaza metabolismul.',
      studyTitle: 'Water, Hydration and Health',
      studyAuthors: 'Popkin BM et al.',
      studyJournal: 'Nutrition Reviews',
      studyYear: 2010,
      studyDoi: 'https://doi.org/10.1111/j.1753-4887.2010.00304.x',
      studySummary: 'Adequate hydration is essential for metabolism, body temperature regulation, and organ function. Even mild dehydration can impair cognitive and physical performance.',
    ),
    LongevityTip(
      icon: Icons.restaurant,
      title: 'Placa Harvard',
      description: '1/2 legume, 1/4 proteine, 1/4 cereale integrale.',
      studyTitle: 'Food in the Anthropocene: the EAT-Lancet Commission',
      studyAuthors: 'Willett W et al.',
      studyJournal: 'The Lancet',
      studyYear: 2019,
      studyDoi: 'https://doi.org/10.1016/S0140-6736(18)31809-9',
      studySummary: 'A diet rich in vegetables (half the plate), whole grains, and lean protein reduces risk of chronic disease by up to 25% compared to typical Western diets.',
    ),
    LongevityTip(
      icon: Icons.directions_walk,
      title: 'Mers dupa masa',
      description: '15 minute de mers reduc glicemia cu 30%.',
      studyTitle: 'Acute Effects of Walking on Blood Glucose',
      studyAuthors: 'Buffey AJ et al.',
      studyJournal: 'Sports Medicine',
      studyYear: 2022,
      studyDoi: 'https://doi.org/10.1007/s40279-022-01649-4',
      studySummary: 'Just 2-5 minutes of light walking after meals significantly reduces blood glucose spikes. The effect is most pronounced after dinner and in people with insulin resistance.',
    ),
    LongevityTip(
      icon: Icons.bedtime,
      title: 'Somn 7-8h',
      description: 'Somnul de calitate e fundatia sanatatii.',
      studyTitle: 'Sleep Duration and All-Cause Mortality',
      studyAuthors: 'Cappuccio FP et al.',
      studyJournal: 'Sleep',
      studyYear: 2010,
      studyDoi: 'https://doi.org/10.1093/sleep/33.5.585',
      studySummary: 'Meta-analysis of 1.3 million participants: sleeping 7-8 hours per night is associated with lowest mortality risk. Both short (<6h) and long (>9h) sleep linked to higher risk.',
    ),
    LongevityTip(
      icon: Icons.set_meal,
      title: 'Omega-3',
      description: 'Peste gras de 2-3 ori pe saptamana.',
      studyTitle: 'Omega-3 Fatty Acids and Cardiovascular Disease',
      studyAuthors: 'Hu FB et al.',
      studyJournal: 'BMJ',
      studyYear: 2019,
      studyDoi: 'https://doi.org/10.1136/bmj.l6583',
      studySummary: 'Regular consumption of omega-3 fatty acids from fish (2-3 servings/week) reduces cardiovascular mortality by 8% and coronary heart disease events by 15%.',
    ),
    LongevityTip(
      icon: Icons.self_improvement,
      title: 'Stres si cortizol',
      description: 'Meditatia reduce cortizolul si inflamatia.',
      studyTitle: 'Mindfulness-based Stress Reduction and Cortisol',
      studyAuthors: 'Pascoe MC et al.',
      studyJournal: 'Psychoneuroendocrinology',
      studyYear: 2017,
      studyDoi: 'https://doi.org/10.1016/j.psyneuen.2016.11.010',
      studySummary: 'Systematic review showing mindfulness meditation significantly reduces cortisol levels, with effects comparable to some pharmacological interventions for stress.',
    ),
    LongevityTip(
      icon: Icons.palette,
      title: 'Mananca curcubeul',
      description: 'Cu cat mai colorate farfuriile, cu atat mai sanatos.',
      studyTitle: 'Fruit and Vegetable Consumption and Mortality',
      studyAuthors: 'Wang DD et al.',
      studyJournal: 'Circulation',
      studyYear: 2021,
      studyDoi: 'https://doi.org/10.1161/CIRCULATIONAHA.120.048996',
      studySummary: 'Consuming 5 servings of diverse fruits and vegetables daily was associated with 13% lower all-cause mortality. Greater variety of colors correlates with broader phytonutrient intake.',
    ),
    LongevityTip(
      icon: Icons.fitness_center,
      title: 'Muschi = longevitate',
      description: 'Masa musculara e cel mai bun predictor de longevitate.',
      studyTitle: 'Prognostic Value of Grip Strength',
      studyAuthors: 'Leong DP et al.',
      studyJournal: 'The Lancet',
      studyYear: 2015,
      studyDoi: 'https://doi.org/10.1016/S0140-6736(14)62000-6',
      studySummary: 'Grip strength is a stronger predictor of all-cause mortality than systolic blood pressure. Maintaining muscle mass through resistance training is one of the strongest predictors of longevity.',
    ),
    LongevityTip(
      icon: Icons.favorite,
      title: 'Conexiuni sociale',
      description: 'Relatiile sociale sanatoase cresc speranta de viata.',
      studyTitle: 'Social Relationships and Mortality Risk',
      studyAuthors: 'Holt-Lunstad J et al.',
      studyJournal: 'PLOS Medicine',
      studyYear: 2010,
      studyDoi: 'https://doi.org/10.1371/journal.pmed.1000316',
      studySummary: 'Meta-analysis of 308,849 participants: strong social relationships increase survival odds by 50%, comparable in magnitude to quitting smoking.',
    ),
  ];
}
