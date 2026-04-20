import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/models/recipe.dart';

/// Extra UI-only metadata for local recipes (not in the Recipe model).
class RecipeExtra {
  final int difficulty; // 1=Easy, 2=Medium, 3=Advanced
  final double priceRon;

  const RecipeExtra({required this.difficulty, required this.priceRon});
}

/// Static data for a recipe that doesn't depend on locale.
class _RecipeData {
  final String id;
  final String photoId;
  final int prepTimeMinutes;
  final int servings;
  final int caloriesPerServing;
  final double protein;
  final double carbs;
  final double fat;
  final List<String> tags;
  final int ingredientCount;
  final int stepCount;

  const _RecipeData({
    required this.id,
    required this.photoId,
    required this.prepTimeMinutes,
    required this.servings,
    required this.caloriesPerServing,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.tags,
    required this.ingredientCount,
    required this.stepCount,
  });
}

/// 50 curated local recipes with verified Unsplash photos.
/// All text (title, ingredients, steps) comes from AppLocalizations.
class LocalRecipes {
  LocalRecipes._();

  static String _img(String recipeId) => 'assets/recipes/$recipeId.jpg';

  // ── Extra metadata ──

  static const Map<String, RecipeExtra> extras = {
    'local_1': RecipeExtra(difficulty: 1, priceRon: 12),
    'local_2': RecipeExtra(difficulty: 2, priceRon: 18),
    'local_3': RecipeExtra(difficulty: 1, priceRon: 8),
    'local_4': RecipeExtra(difficulty: 1, priceRon: 15),
    'local_5': RecipeExtra(difficulty: 1, priceRon: 14),
    'local_6': RecipeExtra(difficulty: 1, priceRon: 16),
    'local_7': RecipeExtra(difficulty: 1, priceRon: 12),
    'local_8': RecipeExtra(difficulty: 2, priceRon: 10),
    'local_9': RecipeExtra(difficulty: 2, priceRon: 32),
    'local_10': RecipeExtra(difficulty: 2, priceRon: 20),
    'local_11': RecipeExtra(difficulty: 2, priceRon: 9),
    'local_12': RecipeExtra(difficulty: 2, priceRon: 22),
    'local_13': RecipeExtra(difficulty: 1, priceRon: 11),
    'local_14': RecipeExtra(difficulty: 1, priceRon: 17),
    'local_15': RecipeExtra(difficulty: 2, priceRon: 19),
    'local_16': RecipeExtra(difficulty: 2, priceRon: 14),
    'local_17': RecipeExtra(difficulty: 3, priceRon: 20),
    'local_18': RecipeExtra(difficulty: 2, priceRon: 16),
    'local_19': RecipeExtra(difficulty: 1, priceRon: 10),
    'local_20': RecipeExtra(difficulty: 2, priceRon: 25),
    'local_21': RecipeExtra(difficulty: 1, priceRon: 8),
    'local_22': RecipeExtra(difficulty: 2, priceRon: 22),
    'local_23': RecipeExtra(difficulty: 1, priceRon: 12),
    'local_24': RecipeExtra(difficulty: 2, priceRon: 28),
    'local_25': RecipeExtra(difficulty: 1, priceRon: 15),
    'local_26': RecipeExtra(difficulty: 3, priceRon: 18),
    'local_27': RecipeExtra(difficulty: 1, priceRon: 11),
    'local_28': RecipeExtra(difficulty: 2, priceRon: 24),
    'local_29': RecipeExtra(difficulty: 1, priceRon: 13),
    'local_30': RecipeExtra(difficulty: 2, priceRon: 20),
    'local_31': RecipeExtra(difficulty: 1, priceRon: 14),
    'local_32': RecipeExtra(difficulty: 2, priceRon: 12),
    'local_33': RecipeExtra(difficulty: 2, priceRon: 18),
    'local_34': RecipeExtra(difficulty: 1, priceRon: 10),
    'local_35': RecipeExtra(difficulty: 1, priceRon: 16),
    'local_36': RecipeExtra(difficulty: 1, priceRon: 20),
    'local_37': RecipeExtra(difficulty: 1, priceRon: 15),
    'local_38': RecipeExtra(difficulty: 2, priceRon: 14),
    'local_39': RecipeExtra(difficulty: 2, priceRon: 30),
    'local_40': RecipeExtra(difficulty: 1, priceRon: 12),
    'local_41': RecipeExtra(difficulty: 2, priceRon: 16),
    'local_42': RecipeExtra(difficulty: 1, priceRon: 10),
    'local_43': RecipeExtra(difficulty: 2, priceRon: 22),
    'local_44': RecipeExtra(difficulty: 1, priceRon: 9),
    'local_45': RecipeExtra(difficulty: 2, priceRon: 24),
    'local_46': RecipeExtra(difficulty: 2, priceRon: 18),
    'local_47': RecipeExtra(difficulty: 1, priceRon: 15),
    'local_48': RecipeExtra(difficulty: 2, priceRon: 16),
    'local_49': RecipeExtra(difficulty: 2, priceRon: 12),
    'local_50': RecipeExtra(difficulty: 3, priceRon: 20),
  };

  // ── Static recipe data (non-localizable) ──

  static const List<_RecipeData> _data = [
    _RecipeData(
      id: 'local_1',
      photoId: '1510693206972-df098062cb71',
      prepTimeMinutes: 8,
      servings: 1,
      caloriesPerServing: 280,
      protein: 20,
      carbs: 8,
      fat: 18,
      tags: ['vegetarian', 'rapid', 'high-protein'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_2',
      photoId: '1532550907401-a500c9a57435',
      prepTimeMinutes: 20,
      servings: 1,
      caloriesPerServing: 320,
      protein: 38,
      carbs: 5,
      fat: 14,
      tags: ['high-protein', 'fitness'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_3',
      photoId: '1682622110332-d50f50b7146d',
      prepTimeMinutes: 5,
      servings: 1,
      caloriesPerServing: 380,
      protein: 14,
      carbs: 52,
      fat: 12,
      tags: ['vegetarian', 'rapid', 'meal-prep'],
      ingredientCount: 7,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_4',
      photoId: '1511909525232-61113c912358',
      prepTimeMinutes: 10,
      servings: 1,
      caloriesPerServing: 290,
      protein: 10,
      carbs: 48,
      fat: 7,
      tags: ['vegetarian', 'vegan', 'rapid'],
      ingredientCount: 6,
      stepCount: 3,
    ),
    _RecipeData(
      id: 'local_5',
      photoId: '1761027101409-fa96d88349c7',
      prepTimeMinutes: 5,
      servings: 1,
      caloriesPerServing: 340,
      protein: 10,
      carbs: 30,
      fat: 20,
      tags: ['vegetarian', 'vegan', 'rapid'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_6',
      photoId: '1745126010010-da1c6f5300a9',
      prepTimeMinutes: 10,
      servings: 2,
      caloriesPerServing: 220,
      protein: 8,
      carbs: 12,
      fat: 16,
      tags: ['vegetarian', 'rapid', 'low-carb'],
      ingredientCount: 8,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_7',
      photoId: '1555949258-eb67b1ef0ceb',
      prepTimeMinutes: 15,
      servings: 1,
      caloriesPerServing: 450,
      protein: 28,
      carbs: 52,
      fat: 12,
      tags: ['high-protein'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_8',
      photoId: '1547592166-23ac45744acd',
      prepTimeMinutes: 25,
      servings: 2,
      caloriesPerServing: 180,
      protein: 6,
      carbs: 22,
      fat: 8,
      tags: ['vegetarian', 'comfort-food'],
      ingredientCount: 8,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_9',
      photoId: '1570645314284-8b28f8fac62e',
      prepTimeMinutes: 15,
      servings: 1,
      caloriesPerServing: 410,
      protein: 35,
      carbs: 5,
      fat: 28,
      tags: ['high-protein', 'omega-3', 'low-carb'],
      ingredientCount: 6,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_10',
      photoId: '1551248429-40975aa4de74',
      prepTimeMinutes: 15,
      servings: 1,
      caloriesPerServing: 380,
      protein: 22,
      carbs: 18,
      fat: 24,
      tags: ['high-protein', 'clasic'],
      ingredientCount: 6,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_11',
      photoId: '1676547480642-3e056a4137e8',
      prepTimeMinutes: 20,
      servings: 2,
      caloriesPerServing: 420,
      protein: 16,
      carbs: 50,
      fat: 16,
      tags: ['vegetarian', 'românesc', 'comfort-food'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_12',
      photoId: '1542354254-d856f94968ea',
      prepTimeMinutes: 20,
      servings: 1,
      caloriesPerServing: 460,
      protein: 18,
      carbs: 55,
      fat: 18,
      tags: ['vegetarian', 'vegan', 'healthy'],
      ingredientCount: 8,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_13',
      photoId: '1541288097308-7b8e3f58c4c6',
      prepTimeMinutes: 15,
      servings: 1,
      caloriesPerServing: 310,
      protein: 24,
      carbs: 32,
      fat: 10,
      tags: ['vegetarian', 'high-protein', 'fitness'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_14',
      photoId: '1626700051175-6818013e1d4f',
      prepTimeMinutes: 10,
      servings: 1,
      caloriesPerServing: 390,
      protein: 28,
      carbs: 36,
      fat: 14,
      tags: ['high-protein', 'rapid', 'meal-prep'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_15',
      photoId: '1546069901-ba9599a7e63c',
      prepTimeMinutes: 20,
      servings: 1,
      caloriesPerServing: 350,
      protein: 14,
      carbs: 48,
      fat: 10,
      tags: ['vegetarian', 'vegan', 'healthy'],
      ingredientCount: 8,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_16',
      photoId: '1556741601-487d577bc244',
      prepTimeMinutes: 30,
      servings: 4,
      caloriesPerServing: 280,
      protein: 12,
      carbs: 35,
      fat: 10,
      tags: ['românesc', 'comfort-food'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_17',
      photoId: '1744094127440-55d804337a62',
      prepTimeMinutes: 45,
      servings: 6,
      caloriesPerServing: 320,
      protein: 18,
      carbs: 28,
      fat: 14,
      tags: ['românesc', 'comfort-food'],
      ingredientCount: 8,
      stepCount: 6,
    ),
    _RecipeData(
      id: 'local_18',
      photoId: '1673646960062-9aeb2188335f',
      prepTimeMinutes: 40,
      servings: 4,
      caloriesPerServing: 350,
      protein: 20,
      carbs: 30,
      fat: 16,
      tags: ['românesc', 'high-protein'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_19',
      photoId: '1647532197692-ad9f2ecae422',
      prepTimeMinutes: 5,
      servings: 1,
      caloriesPerServing: 220,
      protein: 8,
      carbs: 35,
      fat: 6,
      tags: ['vegetarian', 'vegan', 'rapid'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_20',
      photoId: '1771384552858-feb0574f958d',
      prepTimeMinutes: 25,
      servings: 2,
      caloriesPerServing: 380,
      protein: 32,
      carbs: 10,
      fat: 24,
      tags: ['high-protein', 'omega-3', 'low-carb'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_21',
      photoId: '1589187154184-995b8a4e740a',
      prepTimeMinutes: 10,
      servings: 2,
      caloriesPerServing: 180,
      protein: 4,
      carbs: 30,
      fat: 5,
      tags: ['vegetarian', 'vegan', 'rapid'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_22',
      photoId: '1711633648859-1eac3e5969b9',
      prepTimeMinutes: 20,
      servings: 2,
      caloriesPerServing: 420,
      protein: 28,
      carbs: 40,
      fat: 16,
      tags: ['high-protein', 'fitness'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_23',
      photoId: '1660288929005-e69b03a7bf37',
      prepTimeMinutes: 8,
      servings: 1,
      caloriesPerServing: 250,
      protein: 20,
      carbs: 12,
      fat: 14,
      tags: ['high-protein', 'rapid', 'low-carb'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_24',
      photoId: '1608877907149-a206d75ba011',
      prepTimeMinutes: 35,
      servings: 2,
      caloriesPerServing: 450,
      protein: 35,
      carbs: 25,
      fat: 22,
      tags: ['high-protein'],
      ingredientCount: 8,
      stepCount: 6,
    ),
    _RecipeData(
      id: 'local_25',
      photoId: '1772476379214-51ae0dc2a9e5',
      prepTimeMinutes: 10,
      servings: 1,
      caloriesPerServing: 300,
      protein: 6,
      carbs: 50,
      fat: 8,
      tags: ['vegetarian', 'rapid'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_26',
      photoId: '1632778149955-e80f8ceca2e8',
      prepTimeMinutes: 50,
      servings: 6,
      caloriesPerServing: 340,
      protein: 22,
      carbs: 32,
      fat: 14,
      tags: ['românesc', 'comfort-food'],
      ingredientCount: 8,
      stepCount: 6,
    ),
    _RecipeData(
      id: 'local_27',
      photoId: '1760533535534-c69f637df2e6',
      prepTimeMinutes: 5,
      servings: 1,
      caloriesPerServing: 200,
      protein: 18,
      carbs: 20,
      fat: 5,
      tags: ['high-protein', 'rapid'],
      ingredientCount: 5,
      stepCount: 3,
    ),
    _RecipeData(
      id: 'local_28',
      photoId: '1742599361498-79824d24e355',
      prepTimeMinutes: 25,
      servings: 2,
      caloriesPerServing: 390,
      protein: 26,
      carbs: 35,
      fat: 16,
      tags: ['high-protein', 'meal-prep'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_29',
      photoId: '1708980108318-4b843e243080',
      prepTimeMinutes: 10,
      servings: 1,
      caloriesPerServing: 280,
      protein: 10,
      carbs: 38,
      fat: 10,
      tags: ['vegetarian', 'rapid', 'healthy'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_30',
      photoId: '1664339030060-191ccb53b5d2',
      prepTimeMinutes: 30,
      servings: 4,
      caloriesPerServing: 360,
      protein: 24,
      carbs: 28,
      fat: 18,
      tags: ['românesc', 'high-protein', 'comfort-food'],
      ingredientCount: 8,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_31',
      photoId: '1627308594190-a057cd4bfac8',
      prepTimeMinutes: 10,
      servings: 1,
      caloriesPerServing: 320,
      protein: 12,
      carbs: 48,
      fat: 8,
      tags: ['vegetarian', 'rapid', 'healthy'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_32',
      photoId: '1476718406336-bb5a9690ee2a',
      prepTimeMinutes: 30,
      servings: 4,
      caloriesPerServing: 180,
      protein: 5,
      carbs: 24,
      fat: 8,
      tags: ['vegetarian', 'vegan', 'comfort-food'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_33',
      photoId: '1623428187969-5da2dcea5ebf',
      prepTimeMinutes: 20,
      servings: 2,
      caloriesPerServing: 420,
      protein: 14,
      carbs: 52,
      fat: 18,
      tags: ['vegetarian', 'vegan', 'healthy'],
      ingredientCount: 7,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_34',
      photoId: '1606149186228-4e5ac94a742e',
      prepTimeMinutes: 15,
      servings: 2,
      caloriesPerServing: 280,
      protein: 18,
      carbs: 35,
      fat: 7,
      tags: ['vegetarian', 'high-protein', 'fitness'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_35',
      photoId: '1561651823-34feb02250e4',
      prepTimeMinutes: 10,
      servings: 1,
      caloriesPerServing: 350,
      protein: 12,
      carbs: 42,
      fat: 14,
      tags: ['vegetarian', 'vegan', 'rapid'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_36',
      photoId: '1550304943-4f24f54ddde9',
      prepTimeMinutes: 15,
      servings: 1,
      caloriesPerServing: 380,
      protein: 30,
      carbs: 18,
      fat: 20,
      tags: ['high-protein', 'clasic'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_37',
      photoId: '1585819531730-06d1aba54ce1',
      prepTimeMinutes: 8,
      servings: 1,
      caloriesPerServing: 310,
      protein: 14,
      carbs: 28,
      fat: 16,
      tags: ['vegetarian', 'rapid'],
      ingredientCount: 5,
      stepCount: 3,
    ),
    _RecipeData(
      id: 'local_38',
      photoId: '1767114915989-c6ab3c8fc42e',
      prepTimeMinutes: 30,
      servings: 4,
      caloriesPerServing: 290,
      protein: 16,
      carbs: 40,
      fat: 6,
      tags: ['vegetarian', 'vegan', 'healthy'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_39',
      photoId: '1604259596863-57153177d40b',
      prepTimeMinutes: 20,
      servings: 1,
      caloriesPerServing: 450,
      protein: 32,
      carbs: 42,
      fat: 16,
      tags: ['high-protein', 'omega-3'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_40',
      photoId: '1552528352-59648b345866',
      prepTimeMinutes: 10,
      servings: 2,
      caloriesPerServing: 220,
      protein: 8,
      carbs: 30,
      fat: 8,
      tags: ['vegetarian', 'rapid', 'healthy'],
      ingredientCount: 5,
      stepCount: 3,
    ),
    _RecipeData(
      id: 'local_41',
      photoId: '1567608285969-48e4bbe0d399',
      prepTimeMinutes: 20,
      servings: 2,
      caloriesPerServing: 400,
      protein: 14,
      carbs: 52,
      fat: 14,
      tags: ['vegetarian', 'comfort-food'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_42',
      photoId: '1506280754576-f6fa8a873550',
      prepTimeMinutes: 10,
      servings: 4,
      caloriesPerServing: 150,
      protein: 5,
      carbs: 18,
      fat: 6,
      tags: ['vegetarian', 'rapid', 'healthy'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_43',
      photoId: '1666819632298-fe15dc7d4c34',
      prepTimeMinutes: 40,
      servings: 6,
      caloriesPerServing: 340,
      protein: 24,
      carbs: 30,
      fat: 12,
      tags: ['high-protein', 'comfort-food'],
      ingredientCount: 8,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_44',
      photoId: '1505253468034-514d2507d914',
      prepTimeMinutes: 5,
      servings: 1,
      caloriesPerServing: 300,
      protein: 10,
      carbs: 48,
      fat: 8,
      tags: ['vegetarian', 'rapid', 'meal-prep'],
      ingredientCount: 6,
      stepCount: 3,
    ),
    _RecipeData(
      id: 'local_45',
      photoId: '1598515213692-5f252f75d785',
      prepTimeMinutes: 25,
      servings: 2,
      caloriesPerServing: 350,
      protein: 35,
      carbs: 15,
      fat: 16,
      tags: ['high-protein', 'fitness', 'low-carb'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_46',
      photoId: '1585975754487-25489eabf36a',
      prepTimeMinutes: 20,
      servings: 2,
      caloriesPerServing: 320,
      protein: 18,
      carbs: 30,
      fat: 14,
      tags: ['high-protein', 'healthy'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_47',
      photoId: '1604909052743-94e838986d24',
      prepTimeMinutes: 10,
      servings: 2,
      caloriesPerServing: 280,
      protein: 22,
      carbs: 25,
      fat: 10,
      tags: ['high-protein', 'rapid', 'meal-prep'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_48',
      photoId: '1593001872095-7d5b3868fb1d',
      prepTimeMinutes: 35,
      servings: 4,
      caloriesPerServing: 310,
      protein: 14,
      carbs: 38,
      fat: 12,
      tags: ['vegetarian', 'vegan', 'healthy'],
      ingredientCount: 7,
      stepCount: 5,
    ),
    _RecipeData(
      id: 'local_49',
      photoId: '1645517976245-569a91016f79',
      prepTimeMinutes: 30,
      servings: 8,
      caloriesPerServing: 250,
      protein: 6,
      carbs: 35,
      fat: 10,
      tags: ['vegetarian', 'meal-prep'],
      ingredientCount: 6,
      stepCount: 4,
    ),
    _RecipeData(
      id: 'local_50',
      photoId: '1609770424775-39ec362f2d94',
      prepTimeMinutes: 35,
      servings: 4,
      caloriesPerServing: 380,
      protein: 10,
      carbs: 50,
      fat: 14,
      tags: ['vegetarian', 'comfort-food'],
      ingredientCount: 7,
      stepCount: 5,
    ),
  ];

  // ── Lookup helpers ──

  static RecipeExtra? getExtra(String id) => extras[id];

  /// Build a single localized recipe by ID.
  static Recipe? getById(String id, AppLocalizations l10n) {
    final all = getAll(l10n);
    final idx = all.indexWhere((r) => r.id == id);
    return idx == -1 ? null : all[idx];
  }

  /// Filter recipes by category and/or query.
  static List<Recipe> filter(
    AppLocalizations l10n, {
    String? category,
    String? query,
  }) {
    var list = List<Recipe>.from(getAll(l10n));

    if (category != null && category != l10n.recipesCategoryAll) {
      if (category == l10n.recipesCategoryQuick) {
        list = list.where((r) => r.prepTimeMinutes <= 10).toList();
      } else if (category == l10n.recipesCategoryVegetarian) {
        list = list.where((r) => r.tags.contains('vegetarian')).toList();
      } else if (category == l10n.recipesCategorySnack) {
        list = list.where((r) => r.category == l10n.recipeCatSnack).toList();
      } else {
        list = list.where((r) => r.category == category).toList();
      }
    }

    if (query != null && query.isNotEmpty) {
      final q = query.toLowerCase();
      list = list
          .where(
            (r) =>
                r.title.toLowerCase().contains(q) ||
                r.tags.any((t) => t.toLowerCase().contains(q)),
          )
          .toList();
    }

    return list;
  }

  /// Build all 50 recipes with localized text.
  static List<Recipe> getAll(AppLocalizations l10n) {
    return _data.map((d) => _buildRecipe(d, l10n)).toList();
  }

  static Recipe _buildRecipe(_RecipeData d, AppLocalizations l10n) {
    final title = _getTitle(d.id, l10n);
    final category = _getCategory(d.id, l10n);
    final ingredients = List.generate(
      d.ingredientCount,
      (i) => RecipeIngredient(
        name: _getIngName(d.id, i, l10n),
        quantity: _getIngQty(d.id, i, l10n),
      ),
    );
    final steps = List.generate(d.stepCount, (i) => _getStep(d.id, i, l10n));

    return Recipe(
      id: d.id,
      authorId: 'caloraai',
      authorName: 'Calora Ai',
      title: title,
      photoUrl: _img(d.id),
      ingredients: ingredients,
      steps: steps,
      prepTimeMinutes: d.prepTimeMinutes,
      servings: d.servings,
      caloriesPerServing: d.caloriesPerServing,
      protein: d.protein,
      carbs: d.carbs,
      fat: d.fat,
      category: category,
      tags: d.tags,
      isVerified: true,
      createdAt: DateTime(2025, 1, int.parse(d.id.replaceFirst('local_', ''))),
    );
  }

  // ── l10n string lookups ──

  static String _getTitle(String id, AppLocalizations l10n) {
    switch (id) {
      case 'local_1':
        return l10n.recipeTitle_local_1;
      case 'local_2':
        return l10n.recipeTitle_local_2;
      case 'local_3':
        return l10n.recipeTitle_local_3;
      case 'local_4':
        return l10n.recipeTitle_local_4;
      case 'local_5':
        return l10n.recipeTitle_local_5;
      case 'local_6':
        return l10n.recipeTitle_local_6;
      case 'local_7':
        return l10n.recipeTitle_local_7;
      case 'local_8':
        return l10n.recipeTitle_local_8;
      case 'local_9':
        return l10n.recipeTitle_local_9;
      case 'local_10':
        return l10n.recipeTitle_local_10;
      case 'local_11':
        return l10n.recipeTitle_local_11;
      case 'local_12':
        return l10n.recipeTitle_local_12;
      case 'local_13':
        return l10n.recipeTitle_local_13;
      case 'local_14':
        return l10n.recipeTitle_local_14;
      case 'local_15':
        return l10n.recipeTitle_local_15;
      case 'local_16':
        return l10n.recipeTitle_local_16;
      case 'local_17':
        return l10n.recipeTitle_local_17;
      case 'local_18':
        return l10n.recipeTitle_local_18;
      case 'local_19':
        return l10n.recipeTitle_local_19;
      case 'local_20':
        return l10n.recipeTitle_local_20;
      case 'local_21':
        return l10n.recipeTitle_local_21;
      case 'local_22':
        return l10n.recipeTitle_local_22;
      case 'local_23':
        return l10n.recipeTitle_local_23;
      case 'local_24':
        return l10n.recipeTitle_local_24;
      case 'local_25':
        return l10n.recipeTitle_local_25;
      case 'local_26':
        return l10n.recipeTitle_local_26;
      case 'local_27':
        return l10n.recipeTitle_local_27;
      case 'local_28':
        return l10n.recipeTitle_local_28;
      case 'local_29':
        return l10n.recipeTitle_local_29;
      case 'local_30':
        return l10n.recipeTitle_local_30;
      case 'local_31':
        return l10n.recipeTitle_local_31;
      case 'local_32':
        return l10n.recipeTitle_local_32;
      case 'local_33':
        return l10n.recipeTitle_local_33;
      case 'local_34':
        return l10n.recipeTitle_local_34;
      case 'local_35':
        return l10n.recipeTitle_local_35;
      case 'local_36':
        return l10n.recipeTitle_local_36;
      case 'local_37':
        return l10n.recipeTitle_local_37;
      case 'local_38':
        return l10n.recipeTitle_local_38;
      case 'local_39':
        return l10n.recipeTitle_local_39;
      case 'local_40':
        return l10n.recipeTitle_local_40;
      case 'local_41':
        return l10n.recipeTitle_local_41;
      case 'local_42':
        return l10n.recipeTitle_local_42;
      case 'local_43':
        return l10n.recipeTitle_local_43;
      case 'local_44':
        return l10n.recipeTitle_local_44;
      case 'local_45':
        return l10n.recipeTitle_local_45;
      case 'local_46':
        return l10n.recipeTitle_local_46;
      case 'local_47':
        return l10n.recipeTitle_local_47;
      case 'local_48':
        return l10n.recipeTitle_local_48;
      case 'local_49':
        return l10n.recipeTitle_local_49;
      case 'local_50':
        return l10n.recipeTitle_local_50;
      default:
        return id;
    }
  }

  static String _getCategory(String id, AppLocalizations l10n) {
    switch (id) {
      case 'local_1':
        return l10n.recipeCat_local_1;
      case 'local_2':
        return l10n.recipeCat_local_2;
      case 'local_3':
        return l10n.recipeCat_local_3;
      case 'local_4':
        return l10n.recipeCat_local_4;
      case 'local_5':
        return l10n.recipeCat_local_5;
      case 'local_6':
        return l10n.recipeCat_local_6;
      case 'local_7':
        return l10n.recipeCat_local_7;
      case 'local_8':
        return l10n.recipeCat_local_8;
      case 'local_9':
        return l10n.recipeCat_local_9;
      case 'local_10':
        return l10n.recipeCat_local_10;
      case 'local_11':
        return l10n.recipeCat_local_11;
      case 'local_12':
        return l10n.recipeCat_local_12;
      case 'local_13':
        return l10n.recipeCat_local_13;
      case 'local_14':
        return l10n.recipeCat_local_14;
      case 'local_15':
        return l10n.recipeCat_local_15;
      case 'local_16':
        return l10n.recipeCat_local_16;
      case 'local_17':
        return l10n.recipeCat_local_17;
      case 'local_18':
        return l10n.recipeCat_local_18;
      case 'local_19':
        return l10n.recipeCat_local_19;
      case 'local_20':
        return l10n.recipeCat_local_20;
      case 'local_21':
        return l10n.recipeCat_local_21;
      case 'local_22':
        return l10n.recipeCat_local_22;
      case 'local_23':
        return l10n.recipeCat_local_23;
      case 'local_24':
        return l10n.recipeCat_local_24;
      case 'local_25':
        return l10n.recipeCat_local_25;
      case 'local_26':
        return l10n.recipeCat_local_26;
      case 'local_27':
        return l10n.recipeCat_local_27;
      case 'local_28':
        return l10n.recipeCat_local_28;
      case 'local_29':
        return l10n.recipeCat_local_29;
      case 'local_30':
        return l10n.recipeCat_local_30;
      case 'local_31':
        return l10n.recipeCat_local_31;
      case 'local_32':
        return l10n.recipeCat_local_32;
      case 'local_33':
        return l10n.recipeCat_local_33;
      case 'local_34':
        return l10n.recipeCat_local_34;
      case 'local_35':
        return l10n.recipeCat_local_35;
      case 'local_36':
        return l10n.recipeCat_local_36;
      case 'local_37':
        return l10n.recipeCat_local_37;
      case 'local_38':
        return l10n.recipeCat_local_38;
      case 'local_39':
        return l10n.recipeCat_local_39;
      case 'local_40':
        return l10n.recipeCat_local_40;
      case 'local_41':
        return l10n.recipeCat_local_41;
      case 'local_42':
        return l10n.recipeCat_local_42;
      case 'local_43':
        return l10n.recipeCat_local_43;
      case 'local_44':
        return l10n.recipeCat_local_44;
      case 'local_45':
        return l10n.recipeCat_local_45;
      case 'local_46':
        return l10n.recipeCat_local_46;
      case 'local_47':
        return l10n.recipeCat_local_47;
      case 'local_48':
        return l10n.recipeCat_local_48;
      case 'local_49':
        return l10n.recipeCat_local_49;
      case 'local_50':
        return l10n.recipeCat_local_50;
      default:
        return id;
    }
  }

  static String _getIngName(String id, int i, AppLocalizations l10n) {
    final key = '${id}_$i';
    switch (key) {
      // local_1
      case 'local_1_0':
        return l10n.recipeIng_local_1_0;
      case 'local_1_1':
        return l10n.recipeIng_local_1_1;
      case 'local_1_2':
        return l10n.recipeIng_local_1_2;
      case 'local_1_3':
        return l10n.recipeIng_local_1_3;
      case 'local_1_4':
        return l10n.recipeIng_local_1_4;
      case 'local_1_5':
        return l10n.recipeIng_local_1_5;
      case 'local_1_6':
        return l10n.recipeIng_local_1_6;
      // local_2
      case 'local_2_0':
        return l10n.recipeIng_local_2_0;
      case 'local_2_1':
        return l10n.recipeIng_local_2_1;
      case 'local_2_2':
        return l10n.recipeIng_local_2_2;
      case 'local_2_3':
        return l10n.recipeIng_local_2_3;
      case 'local_2_4':
        return l10n.recipeIng_local_2_4;
      case 'local_2_5':
        return l10n.recipeIng_local_2_5;
      case 'local_2_6':
        return l10n.recipeIng_local_2_6;
      // local_3
      case 'local_3_0':
        return l10n.recipeIng_local_3_0;
      case 'local_3_1':
        return l10n.recipeIng_local_3_1;
      case 'local_3_2':
        return l10n.recipeIng_local_3_2;
      case 'local_3_3':
        return l10n.recipeIng_local_3_3;
      case 'local_3_4':
        return l10n.recipeIng_local_3_4;
      case 'local_3_5':
        return l10n.recipeIng_local_3_5;
      case 'local_3_6':
        return l10n.recipeIng_local_3_6;
      // local_4
      case 'local_4_0':
        return l10n.recipeIng_local_4_0;
      case 'local_4_1':
        return l10n.recipeIng_local_4_1;
      case 'local_4_2':
        return l10n.recipeIng_local_4_2;
      case 'local_4_3':
        return l10n.recipeIng_local_4_3;
      case 'local_4_4':
        return l10n.recipeIng_local_4_4;
      case 'local_4_5':
        return l10n.recipeIng_local_4_5;
      // local_5
      case 'local_5_0':
        return l10n.recipeIng_local_5_0;
      case 'local_5_1':
        return l10n.recipeIng_local_5_1;
      case 'local_5_2':
        return l10n.recipeIng_local_5_2;
      case 'local_5_3':
        return l10n.recipeIng_local_5_3;
      case 'local_5_4':
        return l10n.recipeIng_local_5_4;
      case 'local_5_5':
        return l10n.recipeIng_local_5_5;
      // local_6
      case 'local_6_0':
        return l10n.recipeIng_local_6_0;
      case 'local_6_1':
        return l10n.recipeIng_local_6_1;
      case 'local_6_2':
        return l10n.recipeIng_local_6_2;
      case 'local_6_3':
        return l10n.recipeIng_local_6_3;
      case 'local_6_4':
        return l10n.recipeIng_local_6_4;
      case 'local_6_5':
        return l10n.recipeIng_local_6_5;
      case 'local_6_6':
        return l10n.recipeIng_local_6_6;
      case 'local_6_7':
        return l10n.recipeIng_local_6_7;
      // local_7
      case 'local_7_0':
        return l10n.recipeIng_local_7_0;
      case 'local_7_1':
        return l10n.recipeIng_local_7_1;
      case 'local_7_2':
        return l10n.recipeIng_local_7_2;
      case 'local_7_3':
        return l10n.recipeIng_local_7_3;
      case 'local_7_4':
        return l10n.recipeIng_local_7_4;
      case 'local_7_5':
        return l10n.recipeIng_local_7_5;
      case 'local_7_6':
        return l10n.recipeIng_local_7_6;
      // local_8
      case 'local_8_0':
        return l10n.recipeIng_local_8_0;
      case 'local_8_1':
        return l10n.recipeIng_local_8_1;
      case 'local_8_2':
        return l10n.recipeIng_local_8_2;
      case 'local_8_3':
        return l10n.recipeIng_local_8_3;
      case 'local_8_4':
        return l10n.recipeIng_local_8_4;
      case 'local_8_5':
        return l10n.recipeIng_local_8_5;
      case 'local_8_6':
        return l10n.recipeIng_local_8_6;
      case 'local_8_7':
        return l10n.recipeIng_local_8_7;
      // local_9
      case 'local_9_0':
        return l10n.recipeIng_local_9_0;
      case 'local_9_1':
        return l10n.recipeIng_local_9_1;
      case 'local_9_2':
        return l10n.recipeIng_local_9_2;
      case 'local_9_3':
        return l10n.recipeIng_local_9_3;
      case 'local_9_4':
        return l10n.recipeIng_local_9_4;
      case 'local_9_5':
        return l10n.recipeIng_local_9_5;
      // local_10
      case 'local_10_0':
        return l10n.recipeIng_local_10_0;
      case 'local_10_1':
        return l10n.recipeIng_local_10_1;
      case 'local_10_2':
        return l10n.recipeIng_local_10_2;
      case 'local_10_3':
        return l10n.recipeIng_local_10_3;
      case 'local_10_4':
        return l10n.recipeIng_local_10_4;
      case 'local_10_5':
        return l10n.recipeIng_local_10_5;
      // local_11
      case 'local_11_0':
        return l10n.recipeIng_local_11_0;
      case 'local_11_1':
        return l10n.recipeIng_local_11_1;
      case 'local_11_2':
        return l10n.recipeIng_local_11_2;
      case 'local_11_3':
        return l10n.recipeIng_local_11_3;
      case 'local_11_4':
        return l10n.recipeIng_local_11_4;
      case 'local_11_5':
        return l10n.recipeIng_local_11_5;
      // local_12
      case 'local_12_0':
        return l10n.recipeIng_local_12_0;
      case 'local_12_1':
        return l10n.recipeIng_local_12_1;
      case 'local_12_2':
        return l10n.recipeIng_local_12_2;
      case 'local_12_3':
        return l10n.recipeIng_local_12_3;
      case 'local_12_4':
        return l10n.recipeIng_local_12_4;
      case 'local_12_5':
        return l10n.recipeIng_local_12_5;
      case 'local_12_6':
        return l10n.recipeIng_local_12_6;
      case 'local_12_7':
        return l10n.recipeIng_local_12_7;
      // local_13
      case 'local_13_0':
        return l10n.recipeIng_local_13_0;
      case 'local_13_1':
        return l10n.recipeIng_local_13_1;
      case 'local_13_2':
        return l10n.recipeIng_local_13_2;
      case 'local_13_3':
        return l10n.recipeIng_local_13_3;
      case 'local_13_4':
        return l10n.recipeIng_local_13_4;
      case 'local_13_5':
        return l10n.recipeIng_local_13_5;
      case 'local_13_6':
        return l10n.recipeIng_local_13_6;
      // local_14
      case 'local_14_0':
        return l10n.recipeIng_local_14_0;
      case 'local_14_1':
        return l10n.recipeIng_local_14_1;
      case 'local_14_2':
        return l10n.recipeIng_local_14_2;
      case 'local_14_3':
        return l10n.recipeIng_local_14_3;
      case 'local_14_4':
        return l10n.recipeIng_local_14_4;
      case 'local_14_5':
        return l10n.recipeIng_local_14_5;
      case 'local_14_6':
        return l10n.recipeIng_local_14_6;
      // local_15
      case 'local_15_0':
        return l10n.recipeIng_local_15_0;
      case 'local_15_1':
        return l10n.recipeIng_local_15_1;
      case 'local_15_2':
        return l10n.recipeIng_local_15_2;
      case 'local_15_3':
        return l10n.recipeIng_local_15_3;
      case 'local_15_4':
        return l10n.recipeIng_local_15_4;
      case 'local_15_5':
        return l10n.recipeIng_local_15_5;
      case 'local_15_6':
        return l10n.recipeIng_local_15_6;
      case 'local_15_7':
        return l10n.recipeIng_local_15_7;
      // local_16
      case 'local_16_0':
        return l10n.recipeIng_local_16_0;
      case 'local_16_1':
        return l10n.recipeIng_local_16_1;
      case 'local_16_2':
        return l10n.recipeIng_local_16_2;
      case 'local_16_3':
        return l10n.recipeIng_local_16_3;
      case 'local_16_4':
        return l10n.recipeIng_local_16_4;
      case 'local_16_5':
        return l10n.recipeIng_local_16_5;
      case 'local_16_6':
        return l10n.recipeIng_local_16_6;
      // local_17
      case 'local_17_0':
        return l10n.recipeIng_local_17_0;
      case 'local_17_1':
        return l10n.recipeIng_local_17_1;
      case 'local_17_2':
        return l10n.recipeIng_local_17_2;
      case 'local_17_3':
        return l10n.recipeIng_local_17_3;
      case 'local_17_4':
        return l10n.recipeIng_local_17_4;
      case 'local_17_5':
        return l10n.recipeIng_local_17_5;
      case 'local_17_6':
        return l10n.recipeIng_local_17_6;
      case 'local_17_7':
        return l10n.recipeIng_local_17_7;
      // local_18
      case 'local_18_0':
        return l10n.recipeIng_local_18_0;
      case 'local_18_1':
        return l10n.recipeIng_local_18_1;
      case 'local_18_2':
        return l10n.recipeIng_local_18_2;
      case 'local_18_3':
        return l10n.recipeIng_local_18_3;
      case 'local_18_4':
        return l10n.recipeIng_local_18_4;
      case 'local_18_5':
        return l10n.recipeIng_local_18_5;
      case 'local_18_6':
        return l10n.recipeIng_local_18_6;
      // local_19
      case 'local_19_0':
        return l10n.recipeIng_local_19_0;
      case 'local_19_1':
        return l10n.recipeIng_local_19_1;
      case 'local_19_2':
        return l10n.recipeIng_local_19_2;
      case 'local_19_3':
        return l10n.recipeIng_local_19_3;
      case 'local_19_4':
        return l10n.recipeIng_local_19_4;
      case 'local_19_5':
        return l10n.recipeIng_local_19_5;
      // local_20
      case 'local_20_0':
        return l10n.recipeIng_local_20_0;
      case 'local_20_1':
        return l10n.recipeIng_local_20_1;
      case 'local_20_2':
        return l10n.recipeIng_local_20_2;
      case 'local_20_3':
        return l10n.recipeIng_local_20_3;
      case 'local_20_4':
        return l10n.recipeIng_local_20_4;
      case 'local_20_5':
        return l10n.recipeIng_local_20_5;
      case 'local_20_6':
        return l10n.recipeIng_local_20_6;
      // local_21
      case 'local_21_0':
        return l10n.recipeIng_local_21_0;
      case 'local_21_1':
        return l10n.recipeIng_local_21_1;
      case 'local_21_2':
        return l10n.recipeIng_local_21_2;
      case 'local_21_3':
        return l10n.recipeIng_local_21_3;
      case 'local_21_4':
        return l10n.recipeIng_local_21_4;
      case 'local_21_5':
        return l10n.recipeIng_local_21_5;
      // local_22
      case 'local_22_0':
        return l10n.recipeIng_local_22_0;
      case 'local_22_1':
        return l10n.recipeIng_local_22_1;
      case 'local_22_2':
        return l10n.recipeIng_local_22_2;
      case 'local_22_3':
        return l10n.recipeIng_local_22_3;
      case 'local_22_4':
        return l10n.recipeIng_local_22_4;
      case 'local_22_5':
        return l10n.recipeIng_local_22_5;
      case 'local_22_6':
        return l10n.recipeIng_local_22_6;
      // local_23
      case 'local_23_0':
        return l10n.recipeIng_local_23_0;
      case 'local_23_1':
        return l10n.recipeIng_local_23_1;
      case 'local_23_2':
        return l10n.recipeIng_local_23_2;
      case 'local_23_3':
        return l10n.recipeIng_local_23_3;
      case 'local_23_4':
        return l10n.recipeIng_local_23_4;
      case 'local_23_5':
        return l10n.recipeIng_local_23_5;
      // local_24
      case 'local_24_0':
        return l10n.recipeIng_local_24_0;
      case 'local_24_1':
        return l10n.recipeIng_local_24_1;
      case 'local_24_2':
        return l10n.recipeIng_local_24_2;
      case 'local_24_3':
        return l10n.recipeIng_local_24_3;
      case 'local_24_4':
        return l10n.recipeIng_local_24_4;
      case 'local_24_5':
        return l10n.recipeIng_local_24_5;
      case 'local_24_6':
        return l10n.recipeIng_local_24_6;
      case 'local_24_7':
        return l10n.recipeIng_local_24_7;
      // local_25
      case 'local_25_0':
        return l10n.recipeIng_local_25_0;
      case 'local_25_1':
        return l10n.recipeIng_local_25_1;
      case 'local_25_2':
        return l10n.recipeIng_local_25_2;
      case 'local_25_3':
        return l10n.recipeIng_local_25_3;
      case 'local_25_4':
        return l10n.recipeIng_local_25_4;
      case 'local_25_5':
        return l10n.recipeIng_local_25_5;
      // local_26
      case 'local_26_0':
        return l10n.recipeIng_local_26_0;
      case 'local_26_1':
        return l10n.recipeIng_local_26_1;
      case 'local_26_2':
        return l10n.recipeIng_local_26_2;
      case 'local_26_3':
        return l10n.recipeIng_local_26_3;
      case 'local_26_4':
        return l10n.recipeIng_local_26_4;
      case 'local_26_5':
        return l10n.recipeIng_local_26_5;
      case 'local_26_6':
        return l10n.recipeIng_local_26_6;
      case 'local_26_7':
        return l10n.recipeIng_local_26_7;
      // local_27
      case 'local_27_0':
        return l10n.recipeIng_local_27_0;
      case 'local_27_1':
        return l10n.recipeIng_local_27_1;
      case 'local_27_2':
        return l10n.recipeIng_local_27_2;
      case 'local_27_3':
        return l10n.recipeIng_local_27_3;
      case 'local_27_4':
        return l10n.recipeIng_local_27_4;
      // local_28
      case 'local_28_0':
        return l10n.recipeIng_local_28_0;
      case 'local_28_1':
        return l10n.recipeIng_local_28_1;
      case 'local_28_2':
        return l10n.recipeIng_local_28_2;
      case 'local_28_3':
        return l10n.recipeIng_local_28_3;
      case 'local_28_4':
        return l10n.recipeIng_local_28_4;
      case 'local_28_5':
        return l10n.recipeIng_local_28_5;
      case 'local_28_6':
        return l10n.recipeIng_local_28_6;
      // local_29
      case 'local_29_0':
        return l10n.recipeIng_local_29_0;
      case 'local_29_1':
        return l10n.recipeIng_local_29_1;
      case 'local_29_2':
        return l10n.recipeIng_local_29_2;
      case 'local_29_3':
        return l10n.recipeIng_local_29_3;
      case 'local_29_4':
        return l10n.recipeIng_local_29_4;
      case 'local_29_5':
        return l10n.recipeIng_local_29_5;
      // local_30
      case 'local_30_0':
        return l10n.recipeIng_local_30_0;
      case 'local_30_1':
        return l10n.recipeIng_local_30_1;
      case 'local_30_2':
        return l10n.recipeIng_local_30_2;
      case 'local_30_3':
        return l10n.recipeIng_local_30_3;
      case 'local_30_4':
        return l10n.recipeIng_local_30_4;
      case 'local_30_5':
        return l10n.recipeIng_local_30_5;
      case 'local_30_6':
        return l10n.recipeIng_local_30_6;
      case 'local_30_7':
        return l10n.recipeIng_local_30_7;
      // local_31
      case 'local_31_0':
        return l10n.recipeIng_local_31_0;
      case 'local_31_1':
        return l10n.recipeIng_local_31_1;
      case 'local_31_2':
        return l10n.recipeIng_local_31_2;
      case 'local_31_3':
        return l10n.recipeIng_local_31_3;
      case 'local_31_4':
        return l10n.recipeIng_local_31_4;
      case 'local_31_5':
        return l10n.recipeIng_local_31_5;
      // local_32
      case 'local_32_0':
        return l10n.recipeIng_local_32_0;
      case 'local_32_1':
        return l10n.recipeIng_local_32_1;
      case 'local_32_2':
        return l10n.recipeIng_local_32_2;
      case 'local_32_3':
        return l10n.recipeIng_local_32_3;
      case 'local_32_4':
        return l10n.recipeIng_local_32_4;
      case 'local_32_5':
        return l10n.recipeIng_local_32_5;
      case 'local_32_6':
        return l10n.recipeIng_local_32_6;
      // local_33
      case 'local_33_0':
        return l10n.recipeIng_local_33_0;
      case 'local_33_1':
        return l10n.recipeIng_local_33_1;
      case 'local_33_2':
        return l10n.recipeIng_local_33_2;
      case 'local_33_3':
        return l10n.recipeIng_local_33_3;
      case 'local_33_4':
        return l10n.recipeIng_local_33_4;
      case 'local_33_5':
        return l10n.recipeIng_local_33_5;
      case 'local_33_6':
        return l10n.recipeIng_local_33_6;
      // local_34
      case 'local_34_0':
        return l10n.recipeIng_local_34_0;
      case 'local_34_1':
        return l10n.recipeIng_local_34_1;
      case 'local_34_2':
        return l10n.recipeIng_local_34_2;
      case 'local_34_3':
        return l10n.recipeIng_local_34_3;
      case 'local_34_4':
        return l10n.recipeIng_local_34_4;
      case 'local_34_5':
        return l10n.recipeIng_local_34_5;
      // local_35
      case 'local_35_0':
        return l10n.recipeIng_local_35_0;
      case 'local_35_1':
        return l10n.recipeIng_local_35_1;
      case 'local_35_2':
        return l10n.recipeIng_local_35_2;
      case 'local_35_3':
        return l10n.recipeIng_local_35_3;
      case 'local_35_4':
        return l10n.recipeIng_local_35_4;
      case 'local_35_5':
        return l10n.recipeIng_local_35_5;
      // local_36
      case 'local_36_0':
        return l10n.recipeIng_local_36_0;
      case 'local_36_1':
        return l10n.recipeIng_local_36_1;
      case 'local_36_2':
        return l10n.recipeIng_local_36_2;
      case 'local_36_3':
        return l10n.recipeIng_local_36_3;
      case 'local_36_4':
        return l10n.recipeIng_local_36_4;
      case 'local_36_5':
        return l10n.recipeIng_local_36_5;
      case 'local_36_6':
        return l10n.recipeIng_local_36_6;
      // local_37
      case 'local_37_0':
        return l10n.recipeIng_local_37_0;
      case 'local_37_1':
        return l10n.recipeIng_local_37_1;
      case 'local_37_2':
        return l10n.recipeIng_local_37_2;
      case 'local_37_3':
        return l10n.recipeIng_local_37_3;
      case 'local_37_4':
        return l10n.recipeIng_local_37_4;
      // local_38
      case 'local_38_0':
        return l10n.recipeIng_local_38_0;
      case 'local_38_1':
        return l10n.recipeIng_local_38_1;
      case 'local_38_2':
        return l10n.recipeIng_local_38_2;
      case 'local_38_3':
        return l10n.recipeIng_local_38_3;
      case 'local_38_4':
        return l10n.recipeIng_local_38_4;
      case 'local_38_5':
        return l10n.recipeIng_local_38_5;
      case 'local_38_6':
        return l10n.recipeIng_local_38_6;
      // local_39
      case 'local_39_0':
        return l10n.recipeIng_local_39_0;
      case 'local_39_1':
        return l10n.recipeIng_local_39_1;
      case 'local_39_2':
        return l10n.recipeIng_local_39_2;
      case 'local_39_3':
        return l10n.recipeIng_local_39_3;
      case 'local_39_4':
        return l10n.recipeIng_local_39_4;
      case 'local_39_5':
        return l10n.recipeIng_local_39_5;
      case 'local_39_6':
        return l10n.recipeIng_local_39_6;
      // local_40
      case 'local_40_0':
        return l10n.recipeIng_local_40_0;
      case 'local_40_1':
        return l10n.recipeIng_local_40_1;
      case 'local_40_2':
        return l10n.recipeIng_local_40_2;
      case 'local_40_3':
        return l10n.recipeIng_local_40_3;
      case 'local_40_4':
        return l10n.recipeIng_local_40_4;
      // local_41
      case 'local_41_0':
        return l10n.recipeIng_local_41_0;
      case 'local_41_1':
        return l10n.recipeIng_local_41_1;
      case 'local_41_2':
        return l10n.recipeIng_local_41_2;
      case 'local_41_3':
        return l10n.recipeIng_local_41_3;
      case 'local_41_4':
        return l10n.recipeIng_local_41_4;
      case 'local_41_5':
        return l10n.recipeIng_local_41_5;
      // local_42
      case 'local_42_0':
        return l10n.recipeIng_local_42_0;
      case 'local_42_1':
        return l10n.recipeIng_local_42_1;
      case 'local_42_2':
        return l10n.recipeIng_local_42_2;
      case 'local_42_3':
        return l10n.recipeIng_local_42_3;
      case 'local_42_4':
        return l10n.recipeIng_local_42_4;
      case 'local_42_5':
        return l10n.recipeIng_local_42_5;
      // local_43
      case 'local_43_0':
        return l10n.recipeIng_local_43_0;
      case 'local_43_1':
        return l10n.recipeIng_local_43_1;
      case 'local_43_2':
        return l10n.recipeIng_local_43_2;
      case 'local_43_3':
        return l10n.recipeIng_local_43_3;
      case 'local_43_4':
        return l10n.recipeIng_local_43_4;
      case 'local_43_5':
        return l10n.recipeIng_local_43_5;
      case 'local_43_6':
        return l10n.recipeIng_local_43_6;
      case 'local_43_7':
        return l10n.recipeIng_local_43_7;
      // local_44
      case 'local_44_0':
        return l10n.recipeIng_local_44_0;
      case 'local_44_1':
        return l10n.recipeIng_local_44_1;
      case 'local_44_2':
        return l10n.recipeIng_local_44_2;
      case 'local_44_3':
        return l10n.recipeIng_local_44_3;
      case 'local_44_4':
        return l10n.recipeIng_local_44_4;
      case 'local_44_5':
        return l10n.recipeIng_local_44_5;
      // local_45
      case 'local_45_0':
        return l10n.recipeIng_local_45_0;
      case 'local_45_1':
        return l10n.recipeIng_local_45_1;
      case 'local_45_2':
        return l10n.recipeIng_local_45_2;
      case 'local_45_3':
        return l10n.recipeIng_local_45_3;
      case 'local_45_4':
        return l10n.recipeIng_local_45_4;
      case 'local_45_5':
        return l10n.recipeIng_local_45_5;
      case 'local_45_6':
        return l10n.recipeIng_local_45_6;
      // local_46
      case 'local_46_0':
        return l10n.recipeIng_local_46_0;
      case 'local_46_1':
        return l10n.recipeIng_local_46_1;
      case 'local_46_2':
        return l10n.recipeIng_local_46_2;
      case 'local_46_3':
        return l10n.recipeIng_local_46_3;
      case 'local_46_4':
        return l10n.recipeIng_local_46_4;
      case 'local_46_5':
        return l10n.recipeIng_local_46_5;
      case 'local_46_6':
        return l10n.recipeIng_local_46_6;
      // local_47
      case 'local_47_0':
        return l10n.recipeIng_local_47_0;
      case 'local_47_1':
        return l10n.recipeIng_local_47_1;
      case 'local_47_2':
        return l10n.recipeIng_local_47_2;
      case 'local_47_3':
        return l10n.recipeIng_local_47_3;
      case 'local_47_4':
        return l10n.recipeIng_local_47_4;
      case 'local_47_5':
        return l10n.recipeIng_local_47_5;
      // local_48
      case 'local_48_0':
        return l10n.recipeIng_local_48_0;
      case 'local_48_1':
        return l10n.recipeIng_local_48_1;
      case 'local_48_2':
        return l10n.recipeIng_local_48_2;
      case 'local_48_3':
        return l10n.recipeIng_local_48_3;
      case 'local_48_4':
        return l10n.recipeIng_local_48_4;
      case 'local_48_5':
        return l10n.recipeIng_local_48_5;
      case 'local_48_6':
        return l10n.recipeIng_local_48_6;
      // local_49
      case 'local_49_0':
        return l10n.recipeIng_local_49_0;
      case 'local_49_1':
        return l10n.recipeIng_local_49_1;
      case 'local_49_2':
        return l10n.recipeIng_local_49_2;
      case 'local_49_3':
        return l10n.recipeIng_local_49_3;
      case 'local_49_4':
        return l10n.recipeIng_local_49_4;
      case 'local_49_5':
        return l10n.recipeIng_local_49_5;
      // local_50
      case 'local_50_0':
        return l10n.recipeIng_local_50_0;
      case 'local_50_1':
        return l10n.recipeIng_local_50_1;
      case 'local_50_2':
        return l10n.recipeIng_local_50_2;
      case 'local_50_3':
        return l10n.recipeIng_local_50_3;
      case 'local_50_4':
        return l10n.recipeIng_local_50_4;
      case 'local_50_5':
        return l10n.recipeIng_local_50_5;
      case 'local_50_6':
        return l10n.recipeIng_local_50_6;
      default:
        return '';
    }
  }

  static String _getIngQty(String id, int i, AppLocalizations l10n) {
    final key = '${id}_$i';
    switch (key) {
      // local_1
      case 'local_1_0':
        return l10n.recipeIngQty_local_1_0;
      case 'local_1_1':
        return l10n.recipeIngQty_local_1_1;
      case 'local_1_2':
        return l10n.recipeIngQty_local_1_2;
      case 'local_1_3':
        return l10n.recipeIngQty_local_1_3;
      case 'local_1_4':
        return l10n.recipeIngQty_local_1_4;
      case 'local_1_5':
        return l10n.recipeIngQty_local_1_5;
      case 'local_1_6':
        return l10n.recipeIngQty_local_1_6;
      // local_2
      case 'local_2_0':
        return l10n.recipeIngQty_local_2_0;
      case 'local_2_1':
        return l10n.recipeIngQty_local_2_1;
      case 'local_2_2':
        return l10n.recipeIngQty_local_2_2;
      case 'local_2_3':
        return l10n.recipeIngQty_local_2_3;
      case 'local_2_4':
        return l10n.recipeIngQty_local_2_4;
      case 'local_2_5':
        return l10n.recipeIngQty_local_2_5;
      case 'local_2_6':
        return l10n.recipeIngQty_local_2_6;
      // local_3
      case 'local_3_0':
        return l10n.recipeIngQty_local_3_0;
      case 'local_3_1':
        return l10n.recipeIngQty_local_3_1;
      case 'local_3_2':
        return l10n.recipeIngQty_local_3_2;
      case 'local_3_3':
        return l10n.recipeIngQty_local_3_3;
      case 'local_3_4':
        return l10n.recipeIngQty_local_3_4;
      case 'local_3_5':
        return l10n.recipeIngQty_local_3_5;
      case 'local_3_6':
        return l10n.recipeIngQty_local_3_6;
      // local_4
      case 'local_4_0':
        return l10n.recipeIngQty_local_4_0;
      case 'local_4_1':
        return l10n.recipeIngQty_local_4_1;
      case 'local_4_2':
        return l10n.recipeIngQty_local_4_2;
      case 'local_4_3':
        return l10n.recipeIngQty_local_4_3;
      case 'local_4_4':
        return l10n.recipeIngQty_local_4_4;
      case 'local_4_5':
        return l10n.recipeIngQty_local_4_5;
      // local_5
      case 'local_5_0':
        return l10n.recipeIngQty_local_5_0;
      case 'local_5_1':
        return l10n.recipeIngQty_local_5_1;
      case 'local_5_2':
        return l10n.recipeIngQty_local_5_2;
      case 'local_5_3':
        return l10n.recipeIngQty_local_5_3;
      case 'local_5_4':
        return l10n.recipeIngQty_local_5_4;
      case 'local_5_5':
        return l10n.recipeIngQty_local_5_5;
      // local_6
      case 'local_6_0':
        return l10n.recipeIngQty_local_6_0;
      case 'local_6_1':
        return l10n.recipeIngQty_local_6_1;
      case 'local_6_2':
        return l10n.recipeIngQty_local_6_2;
      case 'local_6_3':
        return l10n.recipeIngQty_local_6_3;
      case 'local_6_4':
        return l10n.recipeIngQty_local_6_4;
      case 'local_6_5':
        return l10n.recipeIngQty_local_6_5;
      case 'local_6_6':
        return l10n.recipeIngQty_local_6_6;
      case 'local_6_7':
        return l10n.recipeIngQty_local_6_7;
      // local_7
      case 'local_7_0':
        return l10n.recipeIngQty_local_7_0;
      case 'local_7_1':
        return l10n.recipeIngQty_local_7_1;
      case 'local_7_2':
        return l10n.recipeIngQty_local_7_2;
      case 'local_7_3':
        return l10n.recipeIngQty_local_7_3;
      case 'local_7_4':
        return l10n.recipeIngQty_local_7_4;
      case 'local_7_5':
        return l10n.recipeIngQty_local_7_5;
      case 'local_7_6':
        return l10n.recipeIngQty_local_7_6;
      // local_8
      case 'local_8_0':
        return l10n.recipeIngQty_local_8_0;
      case 'local_8_1':
        return l10n.recipeIngQty_local_8_1;
      case 'local_8_2':
        return l10n.recipeIngQty_local_8_2;
      case 'local_8_3':
        return l10n.recipeIngQty_local_8_3;
      case 'local_8_4':
        return l10n.recipeIngQty_local_8_4;
      case 'local_8_5':
        return l10n.recipeIngQty_local_8_5;
      case 'local_8_6':
        return l10n.recipeIngQty_local_8_6;
      case 'local_8_7':
        return l10n.recipeIngQty_local_8_7;
      // local_9
      case 'local_9_0':
        return l10n.recipeIngQty_local_9_0;
      case 'local_9_1':
        return l10n.recipeIngQty_local_9_1;
      case 'local_9_2':
        return l10n.recipeIngQty_local_9_2;
      case 'local_9_3':
        return l10n.recipeIngQty_local_9_3;
      case 'local_9_4':
        return l10n.recipeIngQty_local_9_4;
      case 'local_9_5':
        return l10n.recipeIngQty_local_9_5;
      // local_10
      case 'local_10_0':
        return l10n.recipeIngQty_local_10_0;
      case 'local_10_1':
        return l10n.recipeIngQty_local_10_1;
      case 'local_10_2':
        return l10n.recipeIngQty_local_10_2;
      case 'local_10_3':
        return l10n.recipeIngQty_local_10_3;
      case 'local_10_4':
        return l10n.recipeIngQty_local_10_4;
      case 'local_10_5':
        return l10n.recipeIngQty_local_10_5;
      // local_11
      case 'local_11_0':
        return l10n.recipeIngQty_local_11_0;
      case 'local_11_1':
        return l10n.recipeIngQty_local_11_1;
      case 'local_11_2':
        return l10n.recipeIngQty_local_11_2;
      case 'local_11_3':
        return l10n.recipeIngQty_local_11_3;
      case 'local_11_4':
        return l10n.recipeIngQty_local_11_4;
      case 'local_11_5':
        return l10n.recipeIngQty_local_11_5;
      // local_12
      case 'local_12_0':
        return l10n.recipeIngQty_local_12_0;
      case 'local_12_1':
        return l10n.recipeIngQty_local_12_1;
      case 'local_12_2':
        return l10n.recipeIngQty_local_12_2;
      case 'local_12_3':
        return l10n.recipeIngQty_local_12_3;
      case 'local_12_4':
        return l10n.recipeIngQty_local_12_4;
      case 'local_12_5':
        return l10n.recipeIngQty_local_12_5;
      case 'local_12_6':
        return l10n.recipeIngQty_local_12_6;
      case 'local_12_7':
        return l10n.recipeIngQty_local_12_7;
      // local_13
      case 'local_13_0':
        return l10n.recipeIngQty_local_13_0;
      case 'local_13_1':
        return l10n.recipeIngQty_local_13_1;
      case 'local_13_2':
        return l10n.recipeIngQty_local_13_2;
      case 'local_13_3':
        return l10n.recipeIngQty_local_13_3;
      case 'local_13_4':
        return l10n.recipeIngQty_local_13_4;
      case 'local_13_5':
        return l10n.recipeIngQty_local_13_5;
      case 'local_13_6':
        return l10n.recipeIngQty_local_13_6;
      // local_14
      case 'local_14_0':
        return l10n.recipeIngQty_local_14_0;
      case 'local_14_1':
        return l10n.recipeIngQty_local_14_1;
      case 'local_14_2':
        return l10n.recipeIngQty_local_14_2;
      case 'local_14_3':
        return l10n.recipeIngQty_local_14_3;
      case 'local_14_4':
        return l10n.recipeIngQty_local_14_4;
      case 'local_14_5':
        return l10n.recipeIngQty_local_14_5;
      case 'local_14_6':
        return l10n.recipeIngQty_local_14_6;
      // local_15
      case 'local_15_0':
        return l10n.recipeIngQty_local_15_0;
      case 'local_15_1':
        return l10n.recipeIngQty_local_15_1;
      case 'local_15_2':
        return l10n.recipeIngQty_local_15_2;
      case 'local_15_3':
        return l10n.recipeIngQty_local_15_3;
      case 'local_15_4':
        return l10n.recipeIngQty_local_15_4;
      case 'local_15_5':
        return l10n.recipeIngQty_local_15_5;
      case 'local_15_6':
        return l10n.recipeIngQty_local_15_6;
      case 'local_15_7':
        return l10n.recipeIngQty_local_15_7;
      // local_16
      case 'local_16_0':
        return l10n.recipeIngQty_local_16_0;
      case 'local_16_1':
        return l10n.recipeIngQty_local_16_1;
      case 'local_16_2':
        return l10n.recipeIngQty_local_16_2;
      case 'local_16_3':
        return l10n.recipeIngQty_local_16_3;
      case 'local_16_4':
        return l10n.recipeIngQty_local_16_4;
      case 'local_16_5':
        return l10n.recipeIngQty_local_16_5;
      case 'local_16_6':
        return l10n.recipeIngQty_local_16_6;
      // local_17
      case 'local_17_0':
        return l10n.recipeIngQty_local_17_0;
      case 'local_17_1':
        return l10n.recipeIngQty_local_17_1;
      case 'local_17_2':
        return l10n.recipeIngQty_local_17_2;
      case 'local_17_3':
        return l10n.recipeIngQty_local_17_3;
      case 'local_17_4':
        return l10n.recipeIngQty_local_17_4;
      case 'local_17_5':
        return l10n.recipeIngQty_local_17_5;
      case 'local_17_6':
        return l10n.recipeIngQty_local_17_6;
      case 'local_17_7':
        return l10n.recipeIngQty_local_17_7;
      // local_18
      case 'local_18_0':
        return l10n.recipeIngQty_local_18_0;
      case 'local_18_1':
        return l10n.recipeIngQty_local_18_1;
      case 'local_18_2':
        return l10n.recipeIngQty_local_18_2;
      case 'local_18_3':
        return l10n.recipeIngQty_local_18_3;
      case 'local_18_4':
        return l10n.recipeIngQty_local_18_4;
      case 'local_18_5':
        return l10n.recipeIngQty_local_18_5;
      case 'local_18_6':
        return l10n.recipeIngQty_local_18_6;
      // local_19
      case 'local_19_0':
        return l10n.recipeIngQty_local_19_0;
      case 'local_19_1':
        return l10n.recipeIngQty_local_19_1;
      case 'local_19_2':
        return l10n.recipeIngQty_local_19_2;
      case 'local_19_3':
        return l10n.recipeIngQty_local_19_3;
      case 'local_19_4':
        return l10n.recipeIngQty_local_19_4;
      case 'local_19_5':
        return l10n.recipeIngQty_local_19_5;
      // local_20
      case 'local_20_0':
        return l10n.recipeIngQty_local_20_0;
      case 'local_20_1':
        return l10n.recipeIngQty_local_20_1;
      case 'local_20_2':
        return l10n.recipeIngQty_local_20_2;
      case 'local_20_3':
        return l10n.recipeIngQty_local_20_3;
      case 'local_20_4':
        return l10n.recipeIngQty_local_20_4;
      case 'local_20_5':
        return l10n.recipeIngQty_local_20_5;
      case 'local_20_6':
        return l10n.recipeIngQty_local_20_6;
      // local_21
      case 'local_21_0':
        return l10n.recipeIngQty_local_21_0;
      case 'local_21_1':
        return l10n.recipeIngQty_local_21_1;
      case 'local_21_2':
        return l10n.recipeIngQty_local_21_2;
      case 'local_21_3':
        return l10n.recipeIngQty_local_21_3;
      case 'local_21_4':
        return l10n.recipeIngQty_local_21_4;
      case 'local_21_5':
        return l10n.recipeIngQty_local_21_5;
      // local_22
      case 'local_22_0':
        return l10n.recipeIngQty_local_22_0;
      case 'local_22_1':
        return l10n.recipeIngQty_local_22_1;
      case 'local_22_2':
        return l10n.recipeIngQty_local_22_2;
      case 'local_22_3':
        return l10n.recipeIngQty_local_22_3;
      case 'local_22_4':
        return l10n.recipeIngQty_local_22_4;
      case 'local_22_5':
        return l10n.recipeIngQty_local_22_5;
      case 'local_22_6':
        return l10n.recipeIngQty_local_22_6;
      // local_23
      case 'local_23_0':
        return l10n.recipeIngQty_local_23_0;
      case 'local_23_1':
        return l10n.recipeIngQty_local_23_1;
      case 'local_23_2':
        return l10n.recipeIngQty_local_23_2;
      case 'local_23_3':
        return l10n.recipeIngQty_local_23_3;
      case 'local_23_4':
        return l10n.recipeIngQty_local_23_4;
      case 'local_23_5':
        return l10n.recipeIngQty_local_23_5;
      // local_24
      case 'local_24_0':
        return l10n.recipeIngQty_local_24_0;
      case 'local_24_1':
        return l10n.recipeIngQty_local_24_1;
      case 'local_24_2':
        return l10n.recipeIngQty_local_24_2;
      case 'local_24_3':
        return l10n.recipeIngQty_local_24_3;
      case 'local_24_4':
        return l10n.recipeIngQty_local_24_4;
      case 'local_24_5':
        return l10n.recipeIngQty_local_24_5;
      case 'local_24_6':
        return l10n.recipeIngQty_local_24_6;
      case 'local_24_7':
        return l10n.recipeIngQty_local_24_7;
      // local_25
      case 'local_25_0':
        return l10n.recipeIngQty_local_25_0;
      case 'local_25_1':
        return l10n.recipeIngQty_local_25_1;
      case 'local_25_2':
        return l10n.recipeIngQty_local_25_2;
      case 'local_25_3':
        return l10n.recipeIngQty_local_25_3;
      case 'local_25_4':
        return l10n.recipeIngQty_local_25_4;
      case 'local_25_5':
        return l10n.recipeIngQty_local_25_5;
      // local_26
      case 'local_26_0':
        return l10n.recipeIngQty_local_26_0;
      case 'local_26_1':
        return l10n.recipeIngQty_local_26_1;
      case 'local_26_2':
        return l10n.recipeIngQty_local_26_2;
      case 'local_26_3':
        return l10n.recipeIngQty_local_26_3;
      case 'local_26_4':
        return l10n.recipeIngQty_local_26_4;
      case 'local_26_5':
        return l10n.recipeIngQty_local_26_5;
      case 'local_26_6':
        return l10n.recipeIngQty_local_26_6;
      case 'local_26_7':
        return l10n.recipeIngQty_local_26_7;
      // local_27
      case 'local_27_0':
        return l10n.recipeIngQty_local_27_0;
      case 'local_27_1':
        return l10n.recipeIngQty_local_27_1;
      case 'local_27_2':
        return l10n.recipeIngQty_local_27_2;
      case 'local_27_3':
        return l10n.recipeIngQty_local_27_3;
      case 'local_27_4':
        return l10n.recipeIngQty_local_27_4;
      // local_28
      case 'local_28_0':
        return l10n.recipeIngQty_local_28_0;
      case 'local_28_1':
        return l10n.recipeIngQty_local_28_1;
      case 'local_28_2':
        return l10n.recipeIngQty_local_28_2;
      case 'local_28_3':
        return l10n.recipeIngQty_local_28_3;
      case 'local_28_4':
        return l10n.recipeIngQty_local_28_4;
      case 'local_28_5':
        return l10n.recipeIngQty_local_28_5;
      case 'local_28_6':
        return l10n.recipeIngQty_local_28_6;
      // local_29
      case 'local_29_0':
        return l10n.recipeIngQty_local_29_0;
      case 'local_29_1':
        return l10n.recipeIngQty_local_29_1;
      case 'local_29_2':
        return l10n.recipeIngQty_local_29_2;
      case 'local_29_3':
        return l10n.recipeIngQty_local_29_3;
      case 'local_29_4':
        return l10n.recipeIngQty_local_29_4;
      case 'local_29_5':
        return l10n.recipeIngQty_local_29_5;
      // local_30
      case 'local_30_0':
        return l10n.recipeIngQty_local_30_0;
      case 'local_30_1':
        return l10n.recipeIngQty_local_30_1;
      case 'local_30_2':
        return l10n.recipeIngQty_local_30_2;
      case 'local_30_3':
        return l10n.recipeIngQty_local_30_3;
      case 'local_30_4':
        return l10n.recipeIngQty_local_30_4;
      case 'local_30_5':
        return l10n.recipeIngQty_local_30_5;
      case 'local_30_6':
        return l10n.recipeIngQty_local_30_6;
      case 'local_30_7':
        return l10n.recipeIngQty_local_30_7;
      // local_31
      case 'local_31_0':
        return l10n.recipeIngQty_local_31_0;
      case 'local_31_1':
        return l10n.recipeIngQty_local_31_1;
      case 'local_31_2':
        return l10n.recipeIngQty_local_31_2;
      case 'local_31_3':
        return l10n.recipeIngQty_local_31_3;
      case 'local_31_4':
        return l10n.recipeIngQty_local_31_4;
      case 'local_31_5':
        return l10n.recipeIngQty_local_31_5;
      // local_32
      case 'local_32_0':
        return l10n.recipeIngQty_local_32_0;
      case 'local_32_1':
        return l10n.recipeIngQty_local_32_1;
      case 'local_32_2':
        return l10n.recipeIngQty_local_32_2;
      case 'local_32_3':
        return l10n.recipeIngQty_local_32_3;
      case 'local_32_4':
        return l10n.recipeIngQty_local_32_4;
      case 'local_32_5':
        return l10n.recipeIngQty_local_32_5;
      case 'local_32_6':
        return l10n.recipeIngQty_local_32_6;
      // local_33
      case 'local_33_0':
        return l10n.recipeIngQty_local_33_0;
      case 'local_33_1':
        return l10n.recipeIngQty_local_33_1;
      case 'local_33_2':
        return l10n.recipeIngQty_local_33_2;
      case 'local_33_3':
        return l10n.recipeIngQty_local_33_3;
      case 'local_33_4':
        return l10n.recipeIngQty_local_33_4;
      case 'local_33_5':
        return l10n.recipeIngQty_local_33_5;
      case 'local_33_6':
        return l10n.recipeIngQty_local_33_6;
      // local_34
      case 'local_34_0':
        return l10n.recipeIngQty_local_34_0;
      case 'local_34_1':
        return l10n.recipeIngQty_local_34_1;
      case 'local_34_2':
        return l10n.recipeIngQty_local_34_2;
      case 'local_34_3':
        return l10n.recipeIngQty_local_34_3;
      case 'local_34_4':
        return l10n.recipeIngQty_local_34_4;
      case 'local_34_5':
        return l10n.recipeIngQty_local_34_5;
      // local_35
      case 'local_35_0':
        return l10n.recipeIngQty_local_35_0;
      case 'local_35_1':
        return l10n.recipeIngQty_local_35_1;
      case 'local_35_2':
        return l10n.recipeIngQty_local_35_2;
      case 'local_35_3':
        return l10n.recipeIngQty_local_35_3;
      case 'local_35_4':
        return l10n.recipeIngQty_local_35_4;
      case 'local_35_5':
        return l10n.recipeIngQty_local_35_5;
      // local_36
      case 'local_36_0':
        return l10n.recipeIngQty_local_36_0;
      case 'local_36_1':
        return l10n.recipeIngQty_local_36_1;
      case 'local_36_2':
        return l10n.recipeIngQty_local_36_2;
      case 'local_36_3':
        return l10n.recipeIngQty_local_36_3;
      case 'local_36_4':
        return l10n.recipeIngQty_local_36_4;
      case 'local_36_5':
        return l10n.recipeIngQty_local_36_5;
      case 'local_36_6':
        return l10n.recipeIngQty_local_36_6;
      // local_37
      case 'local_37_0':
        return l10n.recipeIngQty_local_37_0;
      case 'local_37_1':
        return l10n.recipeIngQty_local_37_1;
      case 'local_37_2':
        return l10n.recipeIngQty_local_37_2;
      case 'local_37_3':
        return l10n.recipeIngQty_local_37_3;
      case 'local_37_4':
        return l10n.recipeIngQty_local_37_4;
      // local_38
      case 'local_38_0':
        return l10n.recipeIngQty_local_38_0;
      case 'local_38_1':
        return l10n.recipeIngQty_local_38_1;
      case 'local_38_2':
        return l10n.recipeIngQty_local_38_2;
      case 'local_38_3':
        return l10n.recipeIngQty_local_38_3;
      case 'local_38_4':
        return l10n.recipeIngQty_local_38_4;
      case 'local_38_5':
        return l10n.recipeIngQty_local_38_5;
      case 'local_38_6':
        return l10n.recipeIngQty_local_38_6;
      // local_39
      case 'local_39_0':
        return l10n.recipeIngQty_local_39_0;
      case 'local_39_1':
        return l10n.recipeIngQty_local_39_1;
      case 'local_39_2':
        return l10n.recipeIngQty_local_39_2;
      case 'local_39_3':
        return l10n.recipeIngQty_local_39_3;
      case 'local_39_4':
        return l10n.recipeIngQty_local_39_4;
      case 'local_39_5':
        return l10n.recipeIngQty_local_39_5;
      case 'local_39_6':
        return l10n.recipeIngQty_local_39_6;
      // local_40
      case 'local_40_0':
        return l10n.recipeIngQty_local_40_0;
      case 'local_40_1':
        return l10n.recipeIngQty_local_40_1;
      case 'local_40_2':
        return l10n.recipeIngQty_local_40_2;
      case 'local_40_3':
        return l10n.recipeIngQty_local_40_3;
      case 'local_40_4':
        return l10n.recipeIngQty_local_40_4;
      // local_41
      case 'local_41_0':
        return l10n.recipeIngQty_local_41_0;
      case 'local_41_1':
        return l10n.recipeIngQty_local_41_1;
      case 'local_41_2':
        return l10n.recipeIngQty_local_41_2;
      case 'local_41_3':
        return l10n.recipeIngQty_local_41_3;
      case 'local_41_4':
        return l10n.recipeIngQty_local_41_4;
      case 'local_41_5':
        return l10n.recipeIngQty_local_41_5;
      // local_42
      case 'local_42_0':
        return l10n.recipeIngQty_local_42_0;
      case 'local_42_1':
        return l10n.recipeIngQty_local_42_1;
      case 'local_42_2':
        return l10n.recipeIngQty_local_42_2;
      case 'local_42_3':
        return l10n.recipeIngQty_local_42_3;
      case 'local_42_4':
        return l10n.recipeIngQty_local_42_4;
      case 'local_42_5':
        return l10n.recipeIngQty_local_42_5;
      // local_43
      case 'local_43_0':
        return l10n.recipeIngQty_local_43_0;
      case 'local_43_1':
        return l10n.recipeIngQty_local_43_1;
      case 'local_43_2':
        return l10n.recipeIngQty_local_43_2;
      case 'local_43_3':
        return l10n.recipeIngQty_local_43_3;
      case 'local_43_4':
        return l10n.recipeIngQty_local_43_4;
      case 'local_43_5':
        return l10n.recipeIngQty_local_43_5;
      case 'local_43_6':
        return l10n.recipeIngQty_local_43_6;
      case 'local_43_7':
        return l10n.recipeIngQty_local_43_7;
      // local_44
      case 'local_44_0':
        return l10n.recipeIngQty_local_44_0;
      case 'local_44_1':
        return l10n.recipeIngQty_local_44_1;
      case 'local_44_2':
        return l10n.recipeIngQty_local_44_2;
      case 'local_44_3':
        return l10n.recipeIngQty_local_44_3;
      case 'local_44_4':
        return l10n.recipeIngQty_local_44_4;
      case 'local_44_5':
        return l10n.recipeIngQty_local_44_5;
      // local_45
      case 'local_45_0':
        return l10n.recipeIngQty_local_45_0;
      case 'local_45_1':
        return l10n.recipeIngQty_local_45_1;
      case 'local_45_2':
        return l10n.recipeIngQty_local_45_2;
      case 'local_45_3':
        return l10n.recipeIngQty_local_45_3;
      case 'local_45_4':
        return l10n.recipeIngQty_local_45_4;
      case 'local_45_5':
        return l10n.recipeIngQty_local_45_5;
      case 'local_45_6':
        return l10n.recipeIngQty_local_45_6;
      // local_46
      case 'local_46_0':
        return l10n.recipeIngQty_local_46_0;
      case 'local_46_1':
        return l10n.recipeIngQty_local_46_1;
      case 'local_46_2':
        return l10n.recipeIngQty_local_46_2;
      case 'local_46_3':
        return l10n.recipeIngQty_local_46_3;
      case 'local_46_4':
        return l10n.recipeIngQty_local_46_4;
      case 'local_46_5':
        return l10n.recipeIngQty_local_46_5;
      case 'local_46_6':
        return l10n.recipeIngQty_local_46_6;
      // local_47
      case 'local_47_0':
        return l10n.recipeIngQty_local_47_0;
      case 'local_47_1':
        return l10n.recipeIngQty_local_47_1;
      case 'local_47_2':
        return l10n.recipeIngQty_local_47_2;
      case 'local_47_3':
        return l10n.recipeIngQty_local_47_3;
      case 'local_47_4':
        return l10n.recipeIngQty_local_47_4;
      case 'local_47_5':
        return l10n.recipeIngQty_local_47_5;
      // local_48
      case 'local_48_0':
        return l10n.recipeIngQty_local_48_0;
      case 'local_48_1':
        return l10n.recipeIngQty_local_48_1;
      case 'local_48_2':
        return l10n.recipeIngQty_local_48_2;
      case 'local_48_3':
        return l10n.recipeIngQty_local_48_3;
      case 'local_48_4':
        return l10n.recipeIngQty_local_48_4;
      case 'local_48_5':
        return l10n.recipeIngQty_local_48_5;
      case 'local_48_6':
        return l10n.recipeIngQty_local_48_6;
      // local_49
      case 'local_49_0':
        return l10n.recipeIngQty_local_49_0;
      case 'local_49_1':
        return l10n.recipeIngQty_local_49_1;
      case 'local_49_2':
        return l10n.recipeIngQty_local_49_2;
      case 'local_49_3':
        return l10n.recipeIngQty_local_49_3;
      case 'local_49_4':
        return l10n.recipeIngQty_local_49_4;
      case 'local_49_5':
        return l10n.recipeIngQty_local_49_5;
      // local_50
      case 'local_50_0':
        return l10n.recipeIngQty_local_50_0;
      case 'local_50_1':
        return l10n.recipeIngQty_local_50_1;
      case 'local_50_2':
        return l10n.recipeIngQty_local_50_2;
      case 'local_50_3':
        return l10n.recipeIngQty_local_50_3;
      case 'local_50_4':
        return l10n.recipeIngQty_local_50_4;
      case 'local_50_5':
        return l10n.recipeIngQty_local_50_5;
      case 'local_50_6':
        return l10n.recipeIngQty_local_50_6;
      default:
        return '';
    }
  }

  static String _getStep(String id, int i, AppLocalizations l10n) {
    final key = '${id}_$i';
    switch (key) {
      // local_1
      case 'local_1_0':
        return l10n.recipeStep_local_1_0;
      case 'local_1_1':
        return l10n.recipeStep_local_1_1;
      case 'local_1_2':
        return l10n.recipeStep_local_1_2;
      case 'local_1_3':
        return l10n.recipeStep_local_1_3;
      case 'local_1_4':
        return l10n.recipeStep_local_1_4;
      // local_2
      case 'local_2_0':
        return l10n.recipeStep_local_2_0;
      case 'local_2_1':
        return l10n.recipeStep_local_2_1;
      case 'local_2_2':
        return l10n.recipeStep_local_2_2;
      case 'local_2_3':
        return l10n.recipeStep_local_2_3;
      case 'local_2_4':
        return l10n.recipeStep_local_2_4;
      // local_3
      case 'local_3_0':
        return l10n.recipeStep_local_3_0;
      case 'local_3_1':
        return l10n.recipeStep_local_3_1;
      case 'local_3_2':
        return l10n.recipeStep_local_3_2;
      case 'local_3_3':
        return l10n.recipeStep_local_3_3;
      // local_4
      case 'local_4_0':
        return l10n.recipeStep_local_4_0;
      case 'local_4_1':
        return l10n.recipeStep_local_4_1;
      case 'local_4_2':
        return l10n.recipeStep_local_4_2;
      // local_5
      case 'local_5_0':
        return l10n.recipeStep_local_5_0;
      case 'local_5_1':
        return l10n.recipeStep_local_5_1;
      case 'local_5_2':
        return l10n.recipeStep_local_5_2;
      case 'local_5_3':
        return l10n.recipeStep_local_5_3;
      // local_6
      case 'local_6_0':
        return l10n.recipeStep_local_6_0;
      case 'local_6_1':
        return l10n.recipeStep_local_6_1;
      case 'local_6_2':
        return l10n.recipeStep_local_6_2;
      case 'local_6_3':
        return l10n.recipeStep_local_6_3;
      case 'local_6_4':
        return l10n.recipeStep_local_6_4;
      // local_7
      case 'local_7_0':
        return l10n.recipeStep_local_7_0;
      case 'local_7_1':
        return l10n.recipeStep_local_7_1;
      case 'local_7_2':
        return l10n.recipeStep_local_7_2;
      case 'local_7_3':
        return l10n.recipeStep_local_7_3;
      case 'local_7_4':
        return l10n.recipeStep_local_7_4;
      // local_8
      case 'local_8_0':
        return l10n.recipeStep_local_8_0;
      case 'local_8_1':
        return l10n.recipeStep_local_8_1;
      case 'local_8_2':
        return l10n.recipeStep_local_8_2;
      case 'local_8_3':
        return l10n.recipeStep_local_8_3;
      case 'local_8_4':
        return l10n.recipeStep_local_8_4;
      // local_9
      case 'local_9_0':
        return l10n.recipeStep_local_9_0;
      case 'local_9_1':
        return l10n.recipeStep_local_9_1;
      case 'local_9_2':
        return l10n.recipeStep_local_9_2;
      case 'local_9_3':
        return l10n.recipeStep_local_9_3;
      case 'local_9_4':
        return l10n.recipeStep_local_9_4;
      // local_10
      case 'local_10_0':
        return l10n.recipeStep_local_10_0;
      case 'local_10_1':
        return l10n.recipeStep_local_10_1;
      case 'local_10_2':
        return l10n.recipeStep_local_10_2;
      case 'local_10_3':
        return l10n.recipeStep_local_10_3;
      case 'local_10_4':
        return l10n.recipeStep_local_10_4;
      // local_11
      case 'local_11_0':
        return l10n.recipeStep_local_11_0;
      case 'local_11_1':
        return l10n.recipeStep_local_11_1;
      case 'local_11_2':
        return l10n.recipeStep_local_11_2;
      case 'local_11_3':
        return l10n.recipeStep_local_11_3;
      // local_12
      case 'local_12_0':
        return l10n.recipeStep_local_12_0;
      case 'local_12_1':
        return l10n.recipeStep_local_12_1;
      case 'local_12_2':
        return l10n.recipeStep_local_12_2;
      case 'local_12_3':
        return l10n.recipeStep_local_12_3;
      case 'local_12_4':
        return l10n.recipeStep_local_12_4;
      // local_13
      case 'local_13_0':
        return l10n.recipeStep_local_13_0;
      case 'local_13_1':
        return l10n.recipeStep_local_13_1;
      case 'local_13_2':
        return l10n.recipeStep_local_13_2;
      case 'local_13_3':
        return l10n.recipeStep_local_13_3;
      case 'local_13_4':
        return l10n.recipeStep_local_13_4;
      // local_14
      case 'local_14_0':
        return l10n.recipeStep_local_14_0;
      case 'local_14_1':
        return l10n.recipeStep_local_14_1;
      case 'local_14_2':
        return l10n.recipeStep_local_14_2;
      case 'local_14_3':
        return l10n.recipeStep_local_14_3;
      case 'local_14_4':
        return l10n.recipeStep_local_14_4;
      // local_15
      case 'local_15_0':
        return l10n.recipeStep_local_15_0;
      case 'local_15_1':
        return l10n.recipeStep_local_15_1;
      case 'local_15_2':
        return l10n.recipeStep_local_15_2;
      case 'local_15_3':
        return l10n.recipeStep_local_15_3;
      case 'local_15_4':
        return l10n.recipeStep_local_15_4;
      // local_16
      case 'local_16_0':
        return l10n.recipeStep_local_16_0;
      case 'local_16_1':
        return l10n.recipeStep_local_16_1;
      case 'local_16_2':
        return l10n.recipeStep_local_16_2;
      case 'local_16_3':
        return l10n.recipeStep_local_16_3;
      case 'local_16_4':
        return l10n.recipeStep_local_16_4;
      // local_17
      case 'local_17_0':
        return l10n.recipeStep_local_17_0;
      case 'local_17_1':
        return l10n.recipeStep_local_17_1;
      case 'local_17_2':
        return l10n.recipeStep_local_17_2;
      case 'local_17_3':
        return l10n.recipeStep_local_17_3;
      case 'local_17_4':
        return l10n.recipeStep_local_17_4;
      case 'local_17_5':
        return l10n.recipeStep_local_17_5;
      // local_18
      case 'local_18_0':
        return l10n.recipeStep_local_18_0;
      case 'local_18_1':
        return l10n.recipeStep_local_18_1;
      case 'local_18_2':
        return l10n.recipeStep_local_18_2;
      case 'local_18_3':
        return l10n.recipeStep_local_18_3;
      case 'local_18_4':
        return l10n.recipeStep_local_18_4;
      // local_19
      case 'local_19_0':
        return l10n.recipeStep_local_19_0;
      case 'local_19_1':
        return l10n.recipeStep_local_19_1;
      case 'local_19_2':
        return l10n.recipeStep_local_19_2;
      case 'local_19_3':
        return l10n.recipeStep_local_19_3;
      // local_20
      case 'local_20_0':
        return l10n.recipeStep_local_20_0;
      case 'local_20_1':
        return l10n.recipeStep_local_20_1;
      case 'local_20_2':
        return l10n.recipeStep_local_20_2;
      case 'local_20_3':
        return l10n.recipeStep_local_20_3;
      case 'local_20_4':
        return l10n.recipeStep_local_20_4;
      // local_21
      case 'local_21_0':
        return l10n.recipeStep_local_21_0;
      case 'local_21_1':
        return l10n.recipeStep_local_21_1;
      case 'local_21_2':
        return l10n.recipeStep_local_21_2;
      case 'local_21_3':
        return l10n.recipeStep_local_21_3;
      // local_22
      case 'local_22_0':
        return l10n.recipeStep_local_22_0;
      case 'local_22_1':
        return l10n.recipeStep_local_22_1;
      case 'local_22_2':
        return l10n.recipeStep_local_22_2;
      case 'local_22_3':
        return l10n.recipeStep_local_22_3;
      case 'local_22_4':
        return l10n.recipeStep_local_22_4;
      // local_23
      case 'local_23_0':
        return l10n.recipeStep_local_23_0;
      case 'local_23_1':
        return l10n.recipeStep_local_23_1;
      case 'local_23_2':
        return l10n.recipeStep_local_23_2;
      case 'local_23_3':
        return l10n.recipeStep_local_23_3;
      // local_24
      case 'local_24_0':
        return l10n.recipeStep_local_24_0;
      case 'local_24_1':
        return l10n.recipeStep_local_24_1;
      case 'local_24_2':
        return l10n.recipeStep_local_24_2;
      case 'local_24_3':
        return l10n.recipeStep_local_24_3;
      case 'local_24_4':
        return l10n.recipeStep_local_24_4;
      case 'local_24_5':
        return l10n.recipeStep_local_24_5;
      // local_25
      case 'local_25_0':
        return l10n.recipeStep_local_25_0;
      case 'local_25_1':
        return l10n.recipeStep_local_25_1;
      case 'local_25_2':
        return l10n.recipeStep_local_25_2;
      case 'local_25_3':
        return l10n.recipeStep_local_25_3;
      // local_26
      case 'local_26_0':
        return l10n.recipeStep_local_26_0;
      case 'local_26_1':
        return l10n.recipeStep_local_26_1;
      case 'local_26_2':
        return l10n.recipeStep_local_26_2;
      case 'local_26_3':
        return l10n.recipeStep_local_26_3;
      case 'local_26_4':
        return l10n.recipeStep_local_26_4;
      case 'local_26_5':
        return l10n.recipeStep_local_26_5;
      // local_27
      case 'local_27_0':
        return l10n.recipeStep_local_27_0;
      case 'local_27_1':
        return l10n.recipeStep_local_27_1;
      case 'local_27_2':
        return l10n.recipeStep_local_27_2;
      // local_28
      case 'local_28_0':
        return l10n.recipeStep_local_28_0;
      case 'local_28_1':
        return l10n.recipeStep_local_28_1;
      case 'local_28_2':
        return l10n.recipeStep_local_28_2;
      case 'local_28_3':
        return l10n.recipeStep_local_28_3;
      case 'local_28_4':
        return l10n.recipeStep_local_28_4;
      // local_29
      case 'local_29_0':
        return l10n.recipeStep_local_29_0;
      case 'local_29_1':
        return l10n.recipeStep_local_29_1;
      case 'local_29_2':
        return l10n.recipeStep_local_29_2;
      case 'local_29_3':
        return l10n.recipeStep_local_29_3;
      // local_30
      case 'local_30_0':
        return l10n.recipeStep_local_30_0;
      case 'local_30_1':
        return l10n.recipeStep_local_30_1;
      case 'local_30_2':
        return l10n.recipeStep_local_30_2;
      case 'local_30_3':
        return l10n.recipeStep_local_30_3;
      case 'local_30_4':
        return l10n.recipeStep_local_30_4;
      // local_31
      case 'local_31_0':
        return l10n.recipeStep_local_31_0;
      case 'local_31_1':
        return l10n.recipeStep_local_31_1;
      case 'local_31_2':
        return l10n.recipeStep_local_31_2;
      case 'local_31_3':
        return l10n.recipeStep_local_31_3;
      // local_32
      case 'local_32_0':
        return l10n.recipeStep_local_32_0;
      case 'local_32_1':
        return l10n.recipeStep_local_32_1;
      case 'local_32_2':
        return l10n.recipeStep_local_32_2;
      case 'local_32_3':
        return l10n.recipeStep_local_32_3;
      case 'local_32_4':
        return l10n.recipeStep_local_32_4;
      // local_33
      case 'local_33_0':
        return l10n.recipeStep_local_33_0;
      case 'local_33_1':
        return l10n.recipeStep_local_33_1;
      case 'local_33_2':
        return l10n.recipeStep_local_33_2;
      case 'local_33_3':
        return l10n.recipeStep_local_33_3;
      // local_34
      case 'local_34_0':
        return l10n.recipeStep_local_34_0;
      case 'local_34_1':
        return l10n.recipeStep_local_34_1;
      case 'local_34_2':
        return l10n.recipeStep_local_34_2;
      case 'local_34_3':
        return l10n.recipeStep_local_34_3;
      // local_35
      case 'local_35_0':
        return l10n.recipeStep_local_35_0;
      case 'local_35_1':
        return l10n.recipeStep_local_35_1;
      case 'local_35_2':
        return l10n.recipeStep_local_35_2;
      case 'local_35_3':
        return l10n.recipeStep_local_35_3;
      // local_36
      case 'local_36_0':
        return l10n.recipeStep_local_36_0;
      case 'local_36_1':
        return l10n.recipeStep_local_36_1;
      case 'local_36_2':
        return l10n.recipeStep_local_36_2;
      case 'local_36_3':
        return l10n.recipeStep_local_36_3;
      case 'local_36_4':
        return l10n.recipeStep_local_36_4;
      // local_37
      case 'local_37_0':
        return l10n.recipeStep_local_37_0;
      case 'local_37_1':
        return l10n.recipeStep_local_37_1;
      case 'local_37_2':
        return l10n.recipeStep_local_37_2;
      // local_38
      case 'local_38_0':
        return l10n.recipeStep_local_38_0;
      case 'local_38_1':
        return l10n.recipeStep_local_38_1;
      case 'local_38_2':
        return l10n.recipeStep_local_38_2;
      case 'local_38_3':
        return l10n.recipeStep_local_38_3;
      case 'local_38_4':
        return l10n.recipeStep_local_38_4;
      // local_39
      case 'local_39_0':
        return l10n.recipeStep_local_39_0;
      case 'local_39_1':
        return l10n.recipeStep_local_39_1;
      case 'local_39_2':
        return l10n.recipeStep_local_39_2;
      case 'local_39_3':
        return l10n.recipeStep_local_39_3;
      case 'local_39_4':
        return l10n.recipeStep_local_39_4;
      // local_40
      case 'local_40_0':
        return l10n.recipeStep_local_40_0;
      case 'local_40_1':
        return l10n.recipeStep_local_40_1;
      case 'local_40_2':
        return l10n.recipeStep_local_40_2;
      // local_41
      case 'local_41_0':
        return l10n.recipeStep_local_41_0;
      case 'local_41_1':
        return l10n.recipeStep_local_41_1;
      case 'local_41_2':
        return l10n.recipeStep_local_41_2;
      case 'local_41_3':
        return l10n.recipeStep_local_41_3;
      // local_42
      case 'local_42_0':
        return l10n.recipeStep_local_42_0;
      case 'local_42_1':
        return l10n.recipeStep_local_42_1;
      case 'local_42_2':
        return l10n.recipeStep_local_42_2;
      case 'local_42_3':
        return l10n.recipeStep_local_42_3;
      // local_43
      case 'local_43_0':
        return l10n.recipeStep_local_43_0;
      case 'local_43_1':
        return l10n.recipeStep_local_43_1;
      case 'local_43_2':
        return l10n.recipeStep_local_43_2;
      case 'local_43_3':
        return l10n.recipeStep_local_43_3;
      case 'local_43_4':
        return l10n.recipeStep_local_43_4;
      // local_44
      case 'local_44_0':
        return l10n.recipeStep_local_44_0;
      case 'local_44_1':
        return l10n.recipeStep_local_44_1;
      case 'local_44_2':
        return l10n.recipeStep_local_44_2;
      // local_45
      case 'local_45_0':
        return l10n.recipeStep_local_45_0;
      case 'local_45_1':
        return l10n.recipeStep_local_45_1;
      case 'local_45_2':
        return l10n.recipeStep_local_45_2;
      case 'local_45_3':
        return l10n.recipeStep_local_45_3;
      case 'local_45_4':
        return l10n.recipeStep_local_45_4;
      // local_46
      case 'local_46_0':
        return l10n.recipeStep_local_46_0;
      case 'local_46_1':
        return l10n.recipeStep_local_46_1;
      case 'local_46_2':
        return l10n.recipeStep_local_46_2;
      case 'local_46_3':
        return l10n.recipeStep_local_46_3;
      case 'local_46_4':
        return l10n.recipeStep_local_46_4;
      // local_47
      case 'local_47_0':
        return l10n.recipeStep_local_47_0;
      case 'local_47_1':
        return l10n.recipeStep_local_47_1;
      case 'local_47_2':
        return l10n.recipeStep_local_47_2;
      case 'local_47_3':
        return l10n.recipeStep_local_47_3;
      // local_48
      case 'local_48_0':
        return l10n.recipeStep_local_48_0;
      case 'local_48_1':
        return l10n.recipeStep_local_48_1;
      case 'local_48_2':
        return l10n.recipeStep_local_48_2;
      case 'local_48_3':
        return l10n.recipeStep_local_48_3;
      case 'local_48_4':
        return l10n.recipeStep_local_48_4;
      // local_49
      case 'local_49_0':
        return l10n.recipeStep_local_49_0;
      case 'local_49_1':
        return l10n.recipeStep_local_49_1;
      case 'local_49_2':
        return l10n.recipeStep_local_49_2;
      case 'local_49_3':
        return l10n.recipeStep_local_49_3;
      // local_50
      case 'local_50_0':
        return l10n.recipeStep_local_50_0;
      case 'local_50_1':
        return l10n.recipeStep_local_50_1;
      case 'local_50_2':
        return l10n.recipeStep_local_50_2;
      case 'local_50_3':
        return l10n.recipeStep_local_50_3;
      case 'local_50_4':
        return l10n.recipeStep_local_50_4;
      default:
        return '';
    }
  }
}
