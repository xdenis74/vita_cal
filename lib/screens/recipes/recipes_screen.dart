import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vita_cal/models/recipe.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/pastel_palette.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/widgets/design/calora_widgets.dart';
import 'data/local_recipes.dart';

class RecipesScreen extends ConsumerStatefulWidget {
  const RecipesScreen({super.key});

  @override
  ConsumerState<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends ConsumerState<RecipesScreen> {
  final _searchController = TextEditingController();
  String? _selectedCategory;
  int _tabIndex = 0; // 0 = My Recipes, 1 = Community

  List<String> get _categories => [
    AppLocalizations.of(context).recipesCategoryAll,
    AppLocalizations.of(context).recipesCategoryFavorite,
    AppLocalizations.of(context).recipesCategoryBreakfast,
    AppLocalizations.of(context).recipesCategoryLunch,
    AppLocalizations.of(context).recipesCategoryDinner,
    AppLocalizations.of(context).recipesCategorySnack,
    AppLocalizations.of(context).recipesCategoryQuick,
    AppLocalizations.of(context).recipesCategoryVegetarian,
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Recipe> _getFilteredRecipes(Set<String> likedIds) {
    final l10n = AppLocalizations.of(context);
    final isFavorite = _selectedCategory == l10n.recipesCategoryFavorite;
    final effectiveCategory = isFavorite ? null : _selectedCategory;
    final all = LocalRecipes.filter(
      l10n,
      category: effectiveCategory,
      query: _searchController.text.isEmpty ? null : _searchController.text,
    );
    if (!isFavorite) return all;
    return all.where((r) => likedIds.contains(r.id)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    _selectedCategory ??= AppLocalizations.of(context).recipesCategoryAll;
    final likedIds = ref.watch(likedRecipeIdsProvider).valueOrNull ?? {};
    final recipes = _getFilteredRecipes(likedIds);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Title (Claude Design: mono kicker + serif h1) ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Builder(
                builder: (context) {
                  final p = PastelPalette.of(context);
                  final isRo =
                      Localizations.localeOf(context).languageCode == 'ro';
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MonoKicker(isRo ? 'Bucătărie' : 'Kitchen', color: p.ink3),
                      const SizedBox(height: 4),
                      Text(
                        AppLocalizations.of(context).recipesTitle,
                        style: GoogleFonts.instrumentSerif(
                          fontSize: 34,
                          color: p.ink1,
                          height: 1.0,
                          letterSpacing: -0.6,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // ── My Recipes / Community toggle ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: CupertinoSlidingSegmentedControl<int>(
                  groupValue: _tabIndex,
                  backgroundColor: isDark
                      ? AppColors.darkSurface
                      : AppColors.lightSurface,
                  thumbColor: AppColors.accent,
                  children: {
                    0: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        AppLocalizations.of(context).socialMyRecipes,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _tabIndex == 0 ? Colors.white : null,
                        ),
                      ),
                    ),
                    1: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Text(
                        AppLocalizations.of(context).socialCommunity,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _tabIndex == 1 ? Colors.white : null,
                        ),
                      ),
                    ),
                  },
                  onValueChanged: (value) {
                    Haptics.selection();
                    setState(() => _tabIndex = value!);
                  },
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Search ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CupertinoSearchTextField(
                controller: _searchController,
                placeholder: AppLocalizations.of(
                  context,
                ).recipesSearchPlaceholder,
                onChanged: (_) => setState(() {}),
                style: TextStyle(
                  color: isDark ? AppColors.darkText : AppColors.lightText,
                ),
              ),
            ),

            const SizedBox(height: 14),

            // ── Filter chips ──
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final selected = _selectedCategory == cat;
                  return GestureDetector(
                    onTap: () {
                      Haptics.selection();
                      setState(() => _selectedCategory = cat);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected
                            ? (cat == AppLocalizations.of(context).recipesCategoryFavorite
                                ? const Color(0xFFFF6B6B)
                                : AppColors.accent)
                            : (isDark
                                  ? AppColors.darkSurface
                                  : AppColors.lightSurface),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (cat == AppLocalizations.of(context).recipesCategoryFavorite) ...[
                            Icon(
                              selected
                                  ? CupertinoIcons.heart_fill
                                  : CupertinoIcons.heart,
                              size: 13,
                              color: selected
                                  ? Colors.white
                                  : const Color(0xFFFF6B6B),
                            ),
                            const SizedBox(width: 5),
                          ],
                          Text(
                            cat,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              letterSpacing: -0.2,
                              color: selected ? Colors.white : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 14),

            // ── Recipe list ──
            Expanded(
              child: _tabIndex == 0
                  ? _buildLocalRecipes(recipes, isDark)
                  : _buildCommunityRecipes(isDark),
            ),
          ],
        ),
      ),

      // Search users FAB (community tab) or Add recipe FAB
      floatingActionButton: _tabIndex == 1
          ? FloatingActionButton(
              heroTag: 'search_users_fab',
              onPressed: () {
                Haptics.light();
                context.push('/search-users');
              },
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              elevation: 4,
              child: const Icon(CupertinoIcons.search, size: 24),
            )
          : FloatingActionButton(
              heroTag: 'add_recipe_fab',
              onPressed: () {
                Haptics.light();
                context.push('/recipes/add');
              },
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              elevation: 4,
              child: const Icon(CupertinoIcons.add, size: 24),
            ),
    );
  }

  Widget _buildLocalRecipes(List<Recipe> recipes, bool isDark) {
    if (recipes.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightCard,
              borderRadius: BorderRadius.circular(20),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.accent.withValues(alpha: 0.12),
                        AppColors.mintGreen.withValues(alpha: 0.08),
                      ],
                    ),
                  ),
                  child: Icon(
                    Icons.menu_book,
                    size: 36,
                    color: AppColors.accent.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  AppLocalizations.of(context).recipesNoResults,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.4,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Haptics.light();
                      context.push('/recipes/add');
                    },
                    icon: const Icon(CupertinoIcons.add, size: 18),
                    label: Text(AppLocalizations.of(context).addRecipeTitle),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        CupertinoSliverRefreshControl(
          onRefresh: () async {
            ref.invalidate(recipesProvider);
            setState(() {});
          },
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              if (index.isOdd) return const SizedBox(height: 16);
              final itemIndex = index ~/ 2;
              return _RecipeCard(recipe: recipes[itemIndex]);
            }, childCount: recipes.length * 2 - 1),
          ),
        ),
      ],
    );
  }

  Widget _buildSortChips(bool isDark) {
    final isRo = Localizations.localeOf(context).languageCode == 'ro';
    final currentSort = ref.watch(communitySortProvider);
    final sortOptions = <String, String>{
      'popular': isRo ? 'Populare' : 'Popular',
      'rating': 'Rating',
      'new': isRo ? 'Noi' : 'New',
    };

    return SizedBox(
      height: 34,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: sortOptions.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final entry = sortOptions.entries.elementAt(index);
          final selected = currentSort == entry.key;
          return GestureDetector(
            onTap: () {
              Haptics.selection();
              ref.read(communitySortProvider.notifier).state = entry.key;
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.accent
                    : (isDark ? AppColors.darkSurface : AppColors.lightSurface),
                borderRadius: BorderRadius.circular(17),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (entry.key == 'rating') ...[
                    Icon(
                      Icons.star_rounded,
                      size: 14,
                      color: selected ? Colors.white : const Color(0xFFF0A83C),
                    ),
                    const SizedBox(width: 4),
                  ],
                  Text(
                    entry.value,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      letterSpacing: -0.2,
                      color: selected ? Colors.white : null,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCommunityRecipes(bool isDark) {
    final communityAsync = ref.watch(communityRecipesProvider);
    final likedIds = ref.watch(likedRecipeIdsProvider).valueOrNull ?? {};
    final l10n = AppLocalizations.of(context);
    final isFavorite = _selectedCategory == l10n.recipesCategoryFavorite;
    return communityAsync.when(
      loading: () => const Center(child: CupertinoActivityIndicator()),
      error: (err, _) => Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightCard,
              borderRadius: BorderRadius.circular(20),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 20,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.accent.withValues(alpha: 0.15),
                        AppColors.mintGreen.withValues(alpha: 0.15),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    CupertinoIcons.wifi_exclamationmark,
                    size: 28,
                    color: AppColors.accent,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppLocalizations.of(context).recipesNoResults,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.3,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                CupertinoButton(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 10,
                  ),
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(12),
                  onPressed: () {
                    Haptics.light();
                    ref.invalidate(communityRecipesProvider);
                  },
                  child: const Icon(
                    CupertinoIcons.refresh,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      data: (allRecipes) {
        final recipes = isFavorite
            ? allRecipes.where((r) => likedIds.contains(r.id)).toList()
            : allRecipes;
        if (recipes.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Container(
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightCard,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.accent.withValues(alpha: 0.15),
                            AppColors.mintGreen.withValues(alpha: 0.10),
                          ],
                        ),
                      ),
                      child: Icon(
                        CupertinoIcons.person_3_fill,
                        size: 36,
                        color: AppColors.accent.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      AppLocalizations.of(context).socialNoCommunityRecipes,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                        color: isDark
                            ? AppColors.darkText
                            : AppColors.lightText,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppLocalizations.of(context).socialPublicRecipeDesc,
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Haptics.light();
                          context.push('/recipes/add');
                        },
                        icon: const Icon(CupertinoIcons.share, size: 18),
                        label: Text(
                          AppLocalizations.of(context).addRecipeTitle,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
        return CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            CupertinoSliverRefreshControl(
              onRefresh: () async {
                ref.invalidate(communityRecipesProvider);
              },
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: _buildSortChips(isDark),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  if (index.isOdd) return const SizedBox(height: 16);
                  final itemIndex = index ~/ 2;
                  final recipe = recipes[itemIndex];
                  return _AnimatedCommunityCard(
                    index: itemIndex,
                    child: _CommunityRecipeCard(recipe: recipe, isDark: isDark),
                  );
                }, childCount: recipes.length * 2 - 1),
              ),
            ),
          ],
        );
      },
    );
  }
}

// ── Staggered fade-in animation wrapper ──

class _AnimatedCommunityCard extends StatefulWidget {
  final int index;
  final Widget child;
  const _AnimatedCommunityCard({required this.index, required this.child});

  @override
  State<_AnimatedCommunityCard> createState() => _AnimatedCommunityCardState();
}

class _AnimatedCommunityCardState extends State<_AnimatedCommunityCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _opacity = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    Future.delayed(Duration(milliseconds: 80 * widget.index), () {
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

// ── Community Recipe Card (premium layout) ──

class _CommunityRecipeCard extends ConsumerStatefulWidget {
  final Recipe recipe;
  final bool isDark;
  const _CommunityRecipeCard({required this.recipe, required this.isDark});

  @override
  ConsumerState<_CommunityRecipeCard> createState() =>
      _CommunityRecipeCardState();
}

class _CommunityRecipeCardState extends ConsumerState<_CommunityRecipeCard> {
  bool? _optimistic; // non-null while toggle in-flight
  late int _likeCount;

  bool _isLiked(Set<String> likedIds) =>
      _optimistic ?? likedIds.contains(widget.recipe.id);

  @override
  void initState() {
    super.initState();
    _likeCount = widget.recipe.likesCount;
  }

  Future<void> _toggleLike(Set<String> likedIds) async {
    if (_optimistic != null) return;
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;
    Haptics.medium();
    final nowLiked = !_isLiked(likedIds);
    setState(() {
      _optimistic = nowLiked;
      _likeCount += nowLiked ? 1 : -1;
    });
    try {
      await ref
          .read(recipeRepositoryProvider)
          .toggleLike(userId, widget.recipe.id);
      ref.invalidate(likedRecipeIdsProvider);
    } catch (_) {
      if (mounted) {
        setState(() {
          _optimistic = !nowLiked;
          _likeCount -= nowLiked ? 1 : -1;
        });
      }
    } finally {
      if (mounted) setState(() => _optimistic = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final recipe = widget.recipe;
    final isDark = widget.isDark;
    final likedIds = ref.watch(likedRecipeIdsProvider).valueOrNull ?? {};
    final liked = _isLiked(likedIds);

    return GestureDetector(
      onTap: () {
        Haptics.light();
        context.push('/recipes/${recipe.id}');
      },
      child: Container(
        height: 240,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.14),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _RecipePhoto(url: recipe.photoUrl),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.2, 0.6, 1.0],
                  colors: [Colors.transparent, Colors.black26, Colors.black87],
                ),
              ),
            ),

            // ── Like button (top right) ──
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: () => _toggleLike(likedIds),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: Icon(
                          liked
                              ? CupertinoIcons.heart_fill
                              : CupertinoIcons.heart,
                          key: ValueKey(liked),
                          size: 18,
                          color: liked
                              ? const Color(0xFFFF6B6B)
                              : Colors.white,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        '$_likeCount',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Bottom info ──
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.title,
                    style: GoogleFonts.instrumentSerif(
                      fontSize: 26,
                      color: Colors.white,
                      height: 1.15,
                      letterSpacing: -0.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Author pill
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Text(
                      '${AppLocalizations.of(context).recipeByAuthor} ${recipe.authorName}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Info chips row
                  Row(
                    children: [
                      if (recipe.avgRating > 0) ...[
                        _InfoChip(
                          icon: Icons.star_rounded,
                          text:
                              '${recipe.avgRating.toStringAsFixed(1)} (${recipe.ratingsCount})',
                          iconColor: const Color(0xFFF0A83C),
                        ),
                        const SizedBox(width: 8),
                      ],
                      _InfoChip(
                        icon: CupertinoIcons.flame,
                        text: '${recipe.caloriesPerServing} kcal',
                      ),
                      const SizedBox(width: 8),
                      _InfoChip(
                        icon: CupertinoIcons.timer,
                        text: '${recipe.prepTimeMinutes} min',
                      ),
                      if (recipe.protein > 0) ...[
                        const SizedBox(width: 8),
                        _InfoChip(
                          icon: CupertinoIcons.bolt_fill,
                          text: '${recipe.protein.toStringAsFixed(0)}g P',
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Info chip for community card ──

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color? iconColor;
  const _InfoChip({required this.icon, required this.text, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: iconColor ?? Colors.white70),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.white70,
              letterSpacing: -0.1,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Recipe Card (Kitchen Stories style) ──

class _RecipeCard extends ConsumerStatefulWidget {
  final Recipe recipe;
  const _RecipeCard({required this.recipe});

  @override
  ConsumerState<_RecipeCard> createState() => _RecipeCardState();
}

class _RecipeCardState extends ConsumerState<_RecipeCard> {
  // Optimistic override — non-null only while a toggle is in-flight.
  bool? _optimistic;

  bool _isLiked(Set<String> likedIds) =>
      _optimistic ?? likedIds.contains(widget.recipe.id);

  Future<void> _toggleLike(Set<String> likedIds) async {
    if (_optimistic != null) return;
    final userId = ref.read(currentUserIdProvider);
    if (userId == null) return;
    Haptics.medium();
    final nowLiked = !_isLiked(likedIds);
    setState(() => _optimistic = nowLiked);
    try {
      await ref.read(recipeRepositoryProvider).toggleLike(userId, widget.recipe.id);
      ref.invalidate(likedRecipeIdsProvider);
    } catch (_) {
      if (mounted) setState(() => _optimistic = !nowLiked);
    } finally {
      if (mounted) setState(() => _optimistic = null);
    }
  }

  PastelTone _categoryTone(BuildContext context, PastelPalette p) {
    final l10n = AppLocalizations.of(context);
    final cat = widget.recipe.category;
    if (cat == l10n.recipeCatBreakfast) return p.peach;
    if (cat == l10n.recipeCatLunch) return p.mint;
    if (cat == l10n.recipeCatDinner) return p.lilac;
    if (cat == l10n.recipeCatSnack) return p.blush;
    return p.crown;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final recipe = widget.recipe;
    final extra = LocalRecipes.getExtra(recipe.id);
    final p = PastelPalette.of(context);
    final tone = _categoryTone(context, p);
    final catColor = tone.deep;
    final likedIds = ref.watch(likedRecipeIdsProvider).valueOrNull ?? {};
    final liked = _isLiked(likedIds);

    return GestureDetector(
      onTap: () {
        Haptics.light();
        context.push('/recipes/${recipe.id}');
      },
      child: Container(
        height: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.12),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _RecipePhoto(url: recipe.photoUrl),

            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.15, 0.5, 1.0],
                  colors: [
                    Colors.transparent,
                    catColor.withValues(alpha: 0.15),
                    Colors.black.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),

            Positioned(
              left: 14,
              top: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: tone.base.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  recipe.category,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: tone.deep,
                    letterSpacing: -0.1,
                  ),
                ),
              ),
            ),

            // Heart button
            Positioned(
              right: 10,
              top: 10,
              child: GestureDetector(
                onTap: () => _toggleLike(likedIds),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.35),
                    shape: BoxShape.circle,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, anim) => ScaleTransition(
                      scale: anim,
                      child: child,
                    ),
                    child: Icon(
                      liked
                          ? CupertinoIcons.heart_fill
                          : CupertinoIcons.heart,
                      key: ValueKey(liked),
                      size: 18,
                      color: liked
                          ? const Color(0xFFFF6B6B)
                          : Colors.white70,
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              left: 18,
              right: 18,
              bottom: 18,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.title,
                    style: GoogleFonts.instrumentSerif(
                      fontSize: 26,
                      color: Colors.white,
                      height: 1.15,
                      letterSpacing: -0.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            const Icon(
                              CupertinoIcons.timer,
                              size: 14,
                              color: Colors.white70,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${recipe.prepTimeMinutes} min',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.white70,
                                letterSpacing: -0.1,
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              width: 3,
                              height: 3,
                              decoration: const BoxDecoration(
                                color: Colors.white38,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const Icon(
                              CupertinoIcons.flame,
                              size: 14,
                              color: Colors.white70,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${recipe.caloriesPerServing} kcal',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.white70,
                                letterSpacing: -0.1,
                              ),
                            ),
                            if (extra != null) ...[
                              Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                ),
                                width: 3,
                                height: 3,
                                decoration: const BoxDecoration(
                                  color: Colors.white38,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  '${extra.priceRon.toInt()} RON',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.white70,
                                    letterSpacing: -0.1,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (extra != null) ...[
                        const SizedBox(width: 8),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: List.generate(3, (i) {
                            return Container(
                              width: 6,
                              height: 6,
                              margin: EdgeInsets.only(left: i > 0 ? 3 : 0),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: i < extra.difficulty
                                    ? AppColors.accent
                                    : Colors.white24,
                              ),
                            );
                          }),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Photo widget with proper loading/error states ──

class _RecipePhoto extends StatelessWidget {
  final String? url;
  const _RecipePhoto({required this.url});

  @override
  Widget build(BuildContext context) {
    if (url == null || url!.isEmpty) {
      return Container(color: AppColors.accentSurface);
    }

    if (url!.startsWith('assets/')) {
      return Image.asset(
        url!,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          color: AppColors.accentSurface,
          child: Icon(
            CupertinoIcons.photo,
            size: 32,
            color: AppColors.accent.withValues(alpha: 0.3),
          ),
        ),
      );
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return CachedNetworkImage(
      imageUrl: url!,
      fit: BoxFit.cover,
      memCacheHeight: 400,
      memCacheWidth: 400,
      fadeInDuration: const Duration(milliseconds: 200),
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: isDark ? const Color(0xFF1E2028) : const Color(0xFFE8E9F2),
        highlightColor: isDark
            ? const Color(0xFF2A2D3A)
            : const Color(0xFFF5F5F8),
        child: Container(color: AppColors.accentSurface),
      ),
      errorWidget: (_, _, _) => Container(
        color: AppColors.accentSurface,
        child: Icon(
          CupertinoIcons.photo,
          size: 32,
          color: AppColors.accent.withValues(alpha: 0.3),
        ),
      ),
    );
  }
}
