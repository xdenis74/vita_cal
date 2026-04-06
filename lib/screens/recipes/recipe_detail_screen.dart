import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/models/recipe.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/models/food_analysis.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/widgets/comments_section.dart';
import 'data/local_recipes.dart';

/// Provider that fetches a single recipe by ID.
final _recipeDetailProvider =
    FutureProvider.family<Recipe, String>((ref, id) async {
  return ref.read(recipeRepositoryProvider).getRecipeById(id);
});

class RecipeDetailScreen extends ConsumerWidget {
  final String recipeId;
  const RecipeDetailScreen({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    // Check local recipes first
    final localRecipe = LocalRecipes.getById(recipeId, l10n);
    if (localRecipe != null) {
      return _DetailBody(recipe: localRecipe);
    }

    // Otherwise fetch from DB
    final recipeAsync = ref.watch(_recipeDetailProvider(recipeId));

    return recipeAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CupertinoActivityIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Text('${l10n.recipeDetailError}: $error', textAlign: TextAlign.center),
          ),
        ),
      ),
      data: (recipe) => _DetailBody(recipe: recipe),
    );
  }
}

// ── Detail Body ──

class _DetailBody extends ConsumerStatefulWidget {
  final Recipe recipe;
  const _DetailBody({required this.recipe});

  @override
  ConsumerState<_DetailBody> createState() => _DetailBodyState();
}

class _DetailBodyState extends ConsumerState<_DetailBody> {
  late List<bool> _checked;
  bool _saving = false;
  bool _bookmarked = false;
  bool _bookmarkLoading = false;

  Recipe get r => widget.recipe;

  @override
  void initState() {
    super.initState();
    _checked = List.filled(r.ingredients.length, false);
    _loadBookmarkState();
  }

  Future<void> _loadBookmarkState() async {
    try {
      final saved =
          await ref.read(socialRepositoryProvider).isRecipeSaved(r.id);
      if (mounted) setState(() => _bookmarked = saved);
    } catch (_) {}
  }

  Future<void> _toggleBookmark() async {
    if (_bookmarkLoading) return;
    setState(() => _bookmarkLoading = true);
    final l10n = AppLocalizations.of(context);

    try {
      if (_bookmarked) {
        await ref.read(socialRepositoryProvider).unsaveRecipe(r.id);
        if (!mounted) return;
        Haptics.light();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.recipeUnsaved),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
        );
      } else {
        await ref.read(socialRepositoryProvider).saveRecipe(r.id);
        if (!mounted) return;
        Haptics.success();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.recipeSaved),
            backgroundColor: AppColors.accent,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
      setState(() => _bookmarked = !_bookmarked);
      ref.invalidate(isRecipeSavedProvider(r.id));
    } catch (_) {
      Haptics.error();
    } finally {
      if (mounted) setState(() => _bookmarkLoading = false);
    }
  }

  Future<void> _addToJournal() async {
    Haptics.medium();
    setState(() => _saving = true);

    try {
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) throw Exception(AppLocalizations.of(context).recipeMustBeAuth);

      final analysis = FoodAnalysis(
        mealName: r.title,
        items: [
          AnalyzedItem(
            name: r.title,
            quantity: '1 ${AppLocalizations.of(context).recipeServing}',
            calories: r.caloriesPerServing,
            protein: r.protein,
            carbs: r.carbs,
            fat: r.fat,
          ),
        ],
        totalCalories: r.caloriesPerServing,
        totalProtein: r.protein,
        totalCarbs: r.carbs,
        totalFat: r.fat,
        healthScore: 8,
        tip: AppLocalizations.of(context).recipeAddedFromCollection,
        proverbKey: 'mens_sana',
      );

      // Map localized category back to Supabase Romanian key
      final l10n = AppLocalizations.of(context);
      String mealType;
      if (r.category == l10n.recipeCatBreakfast) {
        mealType = 'Mic dejun';
      } else if (r.category == l10n.recipeCatLunch) {
        mealType = 'Prânz';
      } else if (r.category == l10n.recipeCatDinner) {
        mealType = 'Cină';
      } else {
        mealType = 'Gustare';
      }

      final meal = await ref.read(mealRepositoryProvider).addMeal(
            userId: userId,
            photoUrl: r.photoUrl,
            mealType: mealType,
            analysis: analysis,
          );
      ref.read(todayMealsProvider.notifier).addMeal(meal);

      if (!mounted) return;
      Haptics.success();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).recipeAddedToJournal),
          backgroundColor: AppColors.accent,
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      Haptics.error();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${AppLocalizations.of(context).recipeDetailError}: $e'),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final extra = LocalRecipes.getExtra(r.id);
    final totalG = r.protein + r.carbs + r.fat;

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Hero ──
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            stretch: true,
            leading: _BackButton(),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.black26,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      _bookmarked
                          ? CupertinoIcons.bookmark_fill
                          : CupertinoIcons.bookmark,
                      color: Colors.white,
                      size: 20,
                    ),
                    onPressed: _bookmarkLoading ? null : _toggleBookmark,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  if (r.photoUrl != null && r.photoUrl!.isNotEmpty)
                    Image.network(
                      r.photoUrl!,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(color: AppColors.accentSurface);
                      },
                      errorBuilder: (_, _, _) => Container(
                        color: AppColors.accentSurface,
                      ),
                    )
                  else
                    Container(color: AppColors.accentSurface),
                  // Gradient
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.5, 1.0],
                        colors: [Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Content ──
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    r.title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${l10n.recipeByAuthor} ${r.authorName}',
                    style: TextStyle(
                      fontSize: 14,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ── Info bar ──
                  _InfoBar(recipe: r, extra: extra),

                  const SizedBox(height: 24),

                  // ── Macros ──
                  _SectionTitle(l10n.recipeNutritionPerServing),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _MacroPill(
                        label: l10n.analysisProtein,
                        grams: r.protein,
                        percent: totalG > 0 ? r.protein / totalG : 0,
                        color: AppColors.protein,
                      ),
                      const SizedBox(width: 8),
                      _MacroPill(
                        label: l10n.analysisCarbs,
                        grams: r.carbs,
                        percent: totalG > 0 ? r.carbs / totalG : 0,
                        color: AppColors.carbs,
                      ),
                      const SizedBox(width: 8),
                      _MacroPill(
                        label: l10n.analysisFat,
                        grams: r.fat,
                        percent: totalG > 0 ? r.fat / totalG : 0,
                        color: AppColors.fat,
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // ── Ingredients ──
                  _SectionTitle(
                      '${l10n.recipeIngredients} (${r.ingredients.length})'),
                  const SizedBox(height: 12),
                  _IngredientsList(
                    ingredients: r.ingredients,
                    checked: _checked,
                    onToggle: (i) {
                      Haptics.selection();
                      setState(() => _checked[i] = !_checked[i]);
                    },
                  ),

                  const SizedBox(height: 28),

                  // ── Steps ──
                  _SectionTitle(l10n.recipePreparationSteps),
                  const SizedBox(height: 16),
                  ...List.generate(r.steps.length, (i) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: AppColors.accent,
                              borderRadius: BorderRadius.circular(9),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${i + 1}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Text(
                                r.steps[i],
                                style: const TextStyle(
                                  fontSize: 15,
                                  height: 1.5,
                                  letterSpacing: -0.2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 28),

                  // ── Comments ──
                  CommentsSection(recipeId: r.id),

                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),

      // ── Bottom button ──
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: SizedBox(
            height: 54,
            child: ElevatedButton.icon(
              onPressed: _saving ? null : _addToJournal,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : const Icon(CupertinoIcons.add_circled, size: 20),
              label: Text(
                l10n.recipeAddToJournalToday,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.4,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Reusable widgets ──

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black26,
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: const Icon(CupertinoIcons.back, color: Colors.white, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
      ),
    );
  }
}

class _InfoBar extends StatelessWidget {
  final Recipe recipe;
  final RecipeExtra? extra;
  const _InfoBar({required this.recipe, required this.extra});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final items = <_InfoItem>[
      _InfoItem(CupertinoIcons.timer, '${recipe.prepTimeMinutes}', 'min'),
      _InfoItem(
          CupertinoIcons.flame, '${recipe.caloriesPerServing}', 'kcal'),
      _InfoItem(
        CupertinoIcons.person_2,
        '${recipe.servings}',
        recipe.servings == 1 ? l10n.recipeServing : l10n.recipeServings,
      ),
      if (extra != null)
        _InfoItem(CupertinoIcons.tag, '${extra!.priceRon.toInt()}', 'RON'),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: items
            .map((item) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.icon, size: 18, color: AppColors.accent),
                    const SizedBox(height: 6),
                    Text(
                      item.value,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.3,
                      ),
                    ),
                    Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ))
            .toList(),
      ),
    );
  }
}

class _InfoItem {
  final IconData icon;
  final String value;
  final String label;
  const _InfoItem(this.icon, this.value, this.label);
}

class _MacroPill extends StatelessWidget {
  final String label;
  final double grams;
  final double percent;
  final Color color;

  const _MacroPill({
    required this.label,
    required this.grams,
    required this.percent,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
            width: 0.5,
          ),
        ),
        child: Column(
          children: [
            Text(
              '${grams.toStringAsFixed(0)}g',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: percent,
                backgroundColor: color.withValues(alpha: 0.12),
                valueColor: AlwaysStoppedAnimation(color),
                minHeight: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IngredientsList extends StatelessWidget {
  final List<RecipeIngredient> ingredients;
  final List<bool> checked;
  final ValueChanged<int> onToggle;

  const _IngredientsList({
    required this.ingredients,
    required this.checked,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withValues(alpha: isDark ? 0.25 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: List.generate(ingredients.length, (i) {
          final ing = ingredients[i];
          final done = checked[i];
          return Column(
            children: [
              InkWell(
                onTap: () => onToggle(i),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 13),
                  child: Row(
                    children: [
                      Icon(
                        done
                            ? CupertinoIcons.checkmark_circle_fill
                            : CupertinoIcons.circle,
                        size: 22,
                        color: done
                            ? AppColors.accent
                            : (isDark
                                ? AppColors.darkDivider
                                : AppColors.lightTextSecondary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          ing.name,
                          style: TextStyle(
                            fontSize: 15,
                            letterSpacing: -0.2,
                            decoration: done
                                ? TextDecoration.lineThrough
                                : null,
                            color: done
                                ? (isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary)
                                : null,
                          ),
                        ),
                      ),
                      Text(
                        ing.quantity,
                        style: TextStyle(
                          fontSize: 13,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (i < ingredients.length - 1)
                Divider(
                  height: 1,
                  indent: 50,
                  color:
                      isDark ? AppColors.darkDivider : AppColors.lightDivider,
                ),
            ],
          );
        }),
      ),
    );
  }
}
