import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/models/recipe.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/models/food_analysis.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/widgets/comments_section.dart';
import 'data/local_recipes.dart';

/// Provider that fetches a single recipe by ID.
final _recipeDetailProvider = FutureProvider.family<Recipe, String>((
  ref,
  id,
) async {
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
      loading: () =>
          const Scaffold(body: Center(child: CupertinoActivityIndicator())),
      error: (error, _) => Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              '${l10n.recipeDetailError}: $error',
              textAlign: TextAlign.center,
            ),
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
  late bool _liked;
  late int _likeCount;
  bool _likeLoading = false;

  Recipe get r => widget.recipe;

  bool get _isCommunityRecipe {
    final userId = ref.read(currentUserIdProvider);
    return r.authorId.isNotEmpty && r.authorId != userId;
  }

  @override
  void initState() {
    super.initState();
    _checked = List.filled(r.ingredients.length, false);
    _liked = r.isLiked;
    _likeCount = r.likesCount;
    _loadBookmarkState();
  }

  Future<void> _loadBookmarkState() async {
    try {
      final saved = await ref
          .read(socialRepositoryProvider)
          .isRecipeSaved(r.id);
      if (mounted) setState(() => _bookmarked = saved);
    } catch (_) {}
  }

  Future<void> _toggleBookmark() async {
    if (_bookmarkLoading) return;
    HapticFeedback.lightImpact();
    setState(() => _bookmarkLoading = true);
    final l10n = AppLocalizations.of(context);

    try {
      if (_bookmarked) {
        await ref.read(socialRepositoryProvider).unsaveRecipe(r.id);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.recipeUnsaved),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      } else {
        await ref.read(socialRepositoryProvider).saveRecipe(r.id);
        if (!mounted) return;
        HapticFeedback.mediumImpact();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.recipeSaved),
            backgroundColor: AppColors.accent,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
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

  Future<void> _toggleLike() async {
    if (_likeLoading) return;
    HapticFeedback.lightImpact();
    setState(() {
      _likeLoading = true;
      _liked = !_liked;
      _likeCount += _liked ? 1 : -1;
    });

    try {
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) return;
      await ref.read(recipeRepositoryProvider).toggleLike(userId, r.id);
    } catch (_) {
      if (mounted) {
        setState(() {
          _liked = !_liked;
          _likeCount += _liked ? 1 : -1;
        });
      }
    } finally {
      if (mounted) setState(() => _likeLoading = false);
    }
  }

  Future<void> _addToJournal() async {
    Haptics.medium();
    setState(() => _saving = true);

    try {
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) {
        throw Exception(AppLocalizations.of(context).recipeMustBeAuth);
      }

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

      final meal = await ref
          .read(mealRepositoryProvider)
          .addMeal(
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      Haptics.error();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${AppLocalizations.of(context).recipeDetailError}: $e',
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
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
              // Like button (community recipes)
              if (_isCommunityRecipe)
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.black26,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      tooltip: l10n.recipeLike,
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: Icon(
                          _liked
                              ? CupertinoIcons.heart_fill
                              : CupertinoIcons.heart,
                          key: ValueKey(_liked),
                          color: _liked
                              ? const Color(0xFFFF6B6B)
                              : Colors.white,
                          size: 20,
                        ),
                      ),
                      onPressed: _likeLoading ? null : _toggleLike,
                    ),
                  ),
                ),
              // Bookmark / Save button
              Padding(
                padding: const EdgeInsets.all(8),
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.black26,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    tooltip: l10n.recipeBookmark,
                    icon: Icon(
                      _bookmarked
                          ? CupertinoIcons.bookmark_fill
                          : CupertinoIcons.bookmark,
                      color: _bookmarked ? AppColors.accent : Colors.white,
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
                    r.photoUrl!.startsWith('assets/')
                        ? Image.asset(
                            r.photoUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) =>
                                Container(color: AppColors.accentSurface),
                          )
                        : CachedNetworkImage(
                            imageUrl: r.photoUrl!,
                            fit: BoxFit.cover,
                            memCacheHeight: 800,
                            memCacheWidth: 800,
                            fadeInDuration: const Duration(milliseconds: 200),
                            placeholder: (_, _) =>
                                Container(color: AppColors.accentSurface),
                            errorWidget: (_, _, _) =>
                                Container(color: AppColors.accentSurface),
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
                  // Title — Instrument Serif (Claude Design)
                  Text(
                    r.title,
                    style: GoogleFonts.instrumentSerif(
                      fontSize: 32,
                      height: 1.1,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Author + like row
                  Row(
                    children: [
                      // Author badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              CupertinoIcons.person_fill,
                              size: 14,
                              color: AppColors.accent,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              '${l10n.recipeByAuthor} ${r.authorName}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.accent,
                                letterSpacing: -0.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      // Like count indicator
                      if (_isCommunityRecipe || r.likesCount > 0)
                        GestureDetector(
                          onTap: _isCommunityRecipe ? _toggleLike : null,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: _liked
                                  ? const Color(
                                      0xFFFF6B6B,
                                    ).withValues(alpha: 0.10)
                                  : (isDark
                                        ? AppColors.darkSurface
                                        : AppColors.lightSurface),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _liked
                                      ? CupertinoIcons.heart_fill
                                      : CupertinoIcons.heart,
                                  size: 15,
                                  color: _liked
                                      ? const Color(0xFFFF6B6B)
                                      : (isDark
                                            ? AppColors.darkTextSecondary
                                            : AppColors.lightTextSecondary),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '$_likeCount',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: _liked
                                        ? const Color(0xFFFF6B6B)
                                        : (isDark
                                              ? AppColors.darkTextSecondary
                                              : AppColors.lightTextSecondary),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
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
                    '${l10n.recipeIngredients} (${r.ingredients.length})',
                  ),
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

                  // ── Ratings & Reviews ──
                  if (_isCommunityRecipe || r.ratingsCount > 0)
                    _ReviewsSection(recipe: r),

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
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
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
      style: GoogleFonts.instrumentSerif(
        fontSize: 24,
        color: Theme.of(context).colorScheme.onSurface,
        height: 1.15,
        letterSpacing: -0.3,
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
      _InfoItem(CupertinoIcons.flame, '${recipe.caloriesPerServing}', 'kcal'),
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
            .map(
              (item) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(item.icon, size: 18, color: AppColors.accent),
                  const SizedBox(height: 6),
                  Text(
                    item.value,
                    style: GoogleFonts.instrumentSerif(
                      fontSize: 20,
                      height: 1.1,
                      letterSpacing: -0.2,
                    ),
                  ),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 10,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      letterSpacing: 0.8,
                    ),
                  ),
                ],
              ),
            )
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
              style: GoogleFonts.instrumentSerif(
                fontSize: 22,
                color: color,
                height: 1.1,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
                letterSpacing: 0.8,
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
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.05),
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
                    horizontal: 16,
                    vertical: 13,
                  ),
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
                  color: isDark
                      ? AppColors.darkDivider
                      : AppColors.lightDivider,
                ),
            ],
          );
        }),
      ),
    );
  }
}

// ── Reviews Section ──

class _ReviewsSection extends ConsumerStatefulWidget {
  final Recipe recipe;
  const _ReviewsSection({required this.recipe});

  @override
  ConsumerState<_ReviewsSection> createState() => _ReviewsSectionState();
}

class _ReviewsSectionState extends ConsumerState<_ReviewsSection> {
  String _timeAgo(DateTime date) {
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return isRo ? 'acum' : 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    return '${diff.inDays}d';
  }

  void _showRatingSheet({int initialRating = 0, String? initialReview}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _RatingBottomSheet(
        recipeId: widget.recipe.id,
        initialRating: initialRating,
        initialReview: initialReview,
        onSubmitted: () {
          ref.invalidate(recipeRatingsProvider(widget.recipe.id));
          ref.invalidate(userRatingProvider(widget.recipe.id));
          ref.invalidate(_recipeDetailProvider(widget.recipe.id));
          ref.invalidate(communityRecipesProvider);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final ratingsAsync = ref.watch(recipeRatingsProvider(widget.recipe.id));
    final userRatingAsync = ref.watch(userRatingProvider(widget.recipe.id));
    final recipe = widget.recipe;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Text(
          isRo ? 'Recenzii' : 'Reviews',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 12),

        // Average rating display
        if (recipe.ratingsCount > 0)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Column(
                  children: [
                    Text(
                      recipe.avgRating.toStringAsFixed(1),
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    _StarRow(rating: recipe.avgRating, size: 18),
                    const SizedBox(height: 4),
                    Text(
                      '${recipe.ratingsCount} ${isRo ? 'recenzii' : 'reviews'}',
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: ratingsAsync.when(
                    loading: () => const CupertinoActivityIndicator(),
                    error: (_, _) => const SizedBox(),
                    data: (ratings) {
                      // Distribution bars
                      final counts = List.filled(5, 0);
                      for (final r in ratings) {
                        final val = (r['rating'] as num).toInt();
                        if (val >= 1 && val <= 5) counts[val - 1]++;
                      }
                      final maxCount = counts.reduce((a, b) => a > b ? a : b);

                      return Column(
                        children: List.generate(5, (i) {
                          final star = 5 - i;
                          final count = counts[star - 1];
                          final fraction = maxCount > 0
                              ? count / maxCount
                              : 0.0;
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 2),
                            child: Row(
                              children: [
                                Text(
                                  '$star',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.lightTextSecondary,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(
                                  Icons.star_rounded,
                                  size: 12,
                                  color: Color(0xFFF0A83C),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(3),
                                    child: LinearProgressIndicator(
                                      value: fraction,
                                      backgroundColor: isDark
                                          ? AppColors.darkDivider
                                          : AppColors.lightDivider,
                                      valueColor: const AlwaysStoppedAnimation(
                                        Color(0xFFF0A83C),
                                      ),
                                      minHeight: 6,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                SizedBox(
                                  width: 20,
                                  child: Text(
                                    '$count',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: isDark
                                          ? AppColors.darkTextSecondary
                                          : AppColors.lightTextSecondary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

        const SizedBox(height: 12),

        // Rate button
        userRatingAsync.when(
          loading: () => const SizedBox(),
          error: (_, _) => const SizedBox(),
          data: (existingRating) {
            final hasRated = existingRating != null;
            return SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  HapticFeedback.lightImpact();
                  _showRatingSheet(
                    initialRating: hasRated
                        ? (existingRating['rating'] as num).toInt()
                        : 0,
                    initialReview: hasRated
                        ? existingRating['review'] as String?
                        : null,
                  );
                },
                icon: Icon(
                  hasRated ? Icons.star_rounded : Icons.star_outline_rounded,
                  size: 20,
                  color: hasRated ? const Color(0xFFF0A83C) : AppColors.accent,
                ),
                label: Text(
                  hasRated
                      ? (isRo ? 'Editează recenzia' : 'Edit review')
                      : (isRo
                            ? 'Evaluează această rețetă'
                            : 'Rate this recipe'),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.accent,
                  side: BorderSide(
                    color: AppColors.accent.withValues(alpha: 0.3),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            );
          },
        ),

        const SizedBox(height: 16),

        // Reviews list
        ratingsAsync.when(
          loading: () => const Center(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: CupertinoActivityIndicator(),
            ),
          ),
          error: (_, _) => const SizedBox(),
          data: (ratings) {
            if (ratings.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Center(
                  child: Text(
                    isRo ? 'Nicio recenzie încă' : 'No reviews yet',
                    style: TextStyle(
                      fontSize: 14,
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ),
              );
            }
            return Column(
              children: List.generate(ratings.length, (i) {
                return _AnimatedReviewTile(
                  index: i,
                  child: _ReviewTile(
                    rating: ratings[i],
                    isDark: isDark,
                    timeAgo: _timeAgo(
                      DateTime.parse(ratings[i]['created_at'] as String),
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ],
    );
  }
}

// ── Star row widget ──

class _StarRow extends StatelessWidget {
  final double rating;
  final double size;
  const _StarRow({required this.rating, this.size = 16});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final starValue = i + 1;
        if (rating >= starValue) {
          return Icon(
            Icons.star_rounded,
            size: size,
            color: const Color(0xFFF0A83C),
          );
        } else if (rating >= starValue - 0.5) {
          return Icon(
            Icons.star_half_rounded,
            size: size,
            color: const Color(0xFFF0A83C),
          );
        } else {
          return Icon(
            Icons.star_outline_rounded,
            size: size,
            color: const Color(0xFFF0A83C).withValues(alpha: 0.3),
          );
        }
      }),
    );
  }
}

// ── Animated review tile ──

class _AnimatedReviewTile extends StatefulWidget {
  final int index;
  final Widget child;
  const _AnimatedReviewTile({required this.index, required this.child});

  @override
  State<_AnimatedReviewTile> createState() => _AnimatedReviewTileState();
}

class _AnimatedReviewTileState extends State<_AnimatedReviewTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    Future.delayed(Duration(milliseconds: 60 * widget.index), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

// ── Review tile ──

class _ReviewTile extends StatelessWidget {
  final Map<String, dynamic> rating;
  final bool isDark;
  final String timeAgo;

  const _ReviewTile({
    required this.rating,
    required this.isDark,
    required this.timeAgo,
  });

  @override
  Widget build(BuildContext context) {
    final profile = rating['profiles'] as Map<String, dynamic>?;
    final name = profile?['name'] as String? ?? '';
    final avatarUrl = profile?['avatar_url'] as String?;
    final review = rating['review'] as String?;
    final stars = (rating['rating'] as num).toInt();

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: isDark
                  ? AppColors.darkSurface
                  : AppColors.lightSurface,
              backgroundImage: avatarUrl != null
                  ? NetworkImage(avatarUrl)
                  : null,
              child: avatarUrl == null
                  ? Text(
                      name.isNotEmpty ? name[0].toUpperCase() : '?',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.accent,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.2,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        timeAgo,
                        style: TextStyle(
                          fontSize: 11,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  _StarRow(rating: stars.toDouble(), size: 14),
                  if (review != null && review.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      review,
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.35,
                        letterSpacing: -0.1,
                        color: isDark
                            ? AppColors.darkText
                            : AppColors.lightText,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Rating Bottom Sheet ──

class _RatingBottomSheet extends ConsumerStatefulWidget {
  final String recipeId;
  final int initialRating;
  final String? initialReview;
  final VoidCallback onSubmitted;

  const _RatingBottomSheet({
    required this.recipeId,
    this.initialRating = 0,
    this.initialReview,
    required this.onSubmitted,
  });

  @override
  ConsumerState<_RatingBottomSheet> createState() => _RatingBottomSheetState();
}

class _RatingBottomSheetState extends ConsumerState<_RatingBottomSheet>
    with SingleTickerProviderStateMixin {
  late int _selectedRating;
  late final TextEditingController _reviewController;
  bool _submitting = false;
  late final AnimationController _glowController;
  late final Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _selectedRating = widget.initialRating;
    _reviewController = TextEditingController(text: widget.initialReview ?? '');
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _glowAnimation = CurvedAnimation(
      parent: _glowController,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _reviewController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  void _selectStar(int star) {
    HapticFeedback.lightImpact();
    setState(() => _selectedRating = star);
    _glowController.forward(from: 0);
  }

  Future<void> _submit() async {
    if (_selectedRating == 0) return;
    HapticFeedback.mediumImpact();
    setState(() => _submitting = true);

    try {
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) return;
      final review = _reviewController.text.trim();
      await ref
          .read(recipeRepositoryProvider)
          .rateRecipe(
            widget.recipeId,
            userId,
            _selectedRating,
            review.isEmpty ? null : review,
          );
      widget.onSubmitted();
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (mounted) {
        Haptics.error();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${AppLocalizations.of(context).commonError}: $e'),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkDivider
                      : AppColors.lightDivider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),

              // Title
              Text(
                isRo ? 'Evaluează rețeta' : 'Rate this recipe',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 20),

              // Star selector
              AnimatedBuilder(
                animation: _glowAnimation,
                builder: (context, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (i) {
                      final star = i + 1;
                      final selected = star <= _selectedRating;
                      final isCurrentStar = star == _selectedRating;
                      final glowOpacity = isCurrentStar
                          ? _glowAnimation.value * 0.4
                          : 0.0;

                      return GestureDetector(
                        onTap: () => _selectStar(star),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: selected
                                  ? [
                                      BoxShadow(
                                        color: const Color(
                                          0xFFF0A83C,
                                        ).withValues(alpha: 0.3 + glowOpacity),
                                        blurRadius: 12 + (glowOpacity * 10),
                                        spreadRadius: glowOpacity * 4,
                                      ),
                                    ]
                                  : null,
                            ),
                            child: Icon(
                              selected
                                  ? Icons.star_rounded
                                  : Icons.star_outline_rounded,
                              size: 44,
                              color: selected
                                  ? const Color(0xFFF0A83C)
                                  : (isDark
                                        ? AppColors.darkDivider
                                        : AppColors.lightTextSecondary),
                            ),
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),
              const SizedBox(height: 8),

              // Rating label
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  _selectedRating == 0
                      ? (isRo ? 'Atinge o stea' : 'Tap a star')
                      : _ratingLabel(_selectedRating, isRo),
                  key: ValueKey(_selectedRating),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: _selectedRating > 0
                        ? const Color(0xFFF0A83C)
                        : (isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Review text field
              Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkSurface
                      : AppColors.lightSurface,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: TextField(
                  controller: _reviewController,
                  decoration: InputDecoration(
                    hintText: isRo
                        ? 'Scrie o recenzie (opțional)'
                        : 'Write a review (optional)',
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(16),
                    hintStyle: TextStyle(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      fontSize: 14,
                    ),
                  ),
                  style: const TextStyle(fontSize: 14),
                  maxLines: 4,
                  minLines: 2,
                  textCapitalization: TextCapitalization.sentences,
                ),
              ),
              const SizedBox(height: 20),

              // Submit button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _selectedRating == 0 || _submitting
                      ? null
                      : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedRating > 0
                        ? AppColors.accent
                        : (isDark
                              ? AppColors.darkSurface
                              : AppColors.lightSurface),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: isDark
                        ? AppColors.darkSurface
                        : AppColors.lightSurface,
                    disabledForegroundColor: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: _submitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          isRo ? 'Trimite recenzia' : 'Submit review',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.3,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _ratingLabel(int rating, bool isRo) {
    switch (rating) {
      case 1:
        return isRo ? 'Slab' : 'Poor';
      case 2:
        return isRo ? 'Mediocru' : 'Fair';
      case 3:
        return isRo ? 'Bun' : 'Good';
      case 4:
        return isRo ? 'Foarte bun' : 'Very good';
      case 5:
        return isRo ? 'Excelent' : 'Excellent';
      default:
        return '';
    }
  }
}
