import 'dart:typed_data';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

import 'package:vita_cal/core/constants/app_constants.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/core/utils/proverbs.dart';
import 'package:vita_cal/core/utils/l10n_helpers.dart';
import 'package:vita_cal/models/food_analysis.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/widgets/health_score_badge.dart';
import 'package:vita_cal/widgets/celebration_overlay.dart';
import 'package:vita_cal/widgets/surprise_insight_sheet.dart';
import 'package:vita_cal/widgets/mystery_badge_overlay.dart';
import 'package:vita_cal/services/variable_rewards_service.dart';
import 'package:vita_cal/providers/gamification_provider.dart';
import 'package:vita_cal/models/gamification.dart';

class AnalysisResultScreen extends ConsumerStatefulWidget {
  final FoodAnalysis analysis;
  final Uint8List imageBytes;
  final String mimeType;

  const AnalysisResultScreen({
    super.key,
    required this.analysis,
    required this.imageBytes,
    required this.mimeType,
  });

  @override
  ConsumerState<AnalysisResultScreen> createState() =>
      _AnalysisResultScreenState();
}

class _AnalysisResultScreenState extends ConsumerState<AnalysisResultScreen>
    with TickerProviderStateMixin {
  late String _selectedMealType;
  bool _isSaving = false;
  bool _showCelebration = false;
  bool _showBadgeOverlay = false;
  VariableReward? _badgeReward;
  late FoodAnalysis _analysis;

  static const _motivationalMessages = [
    'Excelent! Continu\u0103 tot a\u0219a!',
    'O mas\u0103 s\u0103n\u0103toas\u0103, un pas mai aproape!',
    'Ai grij\u0103 de corpul t\u0103u!',
    'Super alegere!',
    'Nutri\u021bie inteligent\u0103!',
  ];

  late AnimationController _staggerController;
  final List<Animation<double>> _itemAnimations = [];

  late AnimationController _slideUpController;
  late Animation<Offset> _slideUpAnimation;

  @override
  void initState() {
    super.initState();
    _analysis = widget.analysis;
    _selectedMealType = AppConstants.mealTypeFromHour(DateTime.now().hour);

    // Stagger animations for food items
    final totalItems = widget.analysis.items.length;
    final totalDuration = 300 + (totalItems * 100);
    _staggerController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: totalDuration),
    );

    for (int i = 0; i < totalItems; i++) {
      final startFraction = (i * 100) / totalDuration;
      final endFraction = min(1.0, ((i * 100) + 300) / totalDuration);
      _itemAnimations.add(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(
            startFraction,
            endFraction,
            curve: Curves.easeOutCubic,
          ),
        ),
      );
    }

    // Slide-up animation for the content
    _slideUpController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _slideUpAnimation =
        Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _slideUpController,
            curve: Curves.easeOutCubic,
          ),
        );

    _staggerController.forward();
    _slideUpController.forward();
  }

  @override
  void dispose() {
    _staggerController.dispose();
    _slideUpController.dispose();
    super.dispose();
  }

  Future<void> _addToJournal() async {
    setState(() => _isSaving = true);
    Haptics.medium();

    try {
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) {
        throw Exception(AppLocalizations.of(context).analysisUserNotAuth);
      }

      await ref
          .read(mealRepositoryProvider)
          .addMeal(
            userId: userId,
            photoUrl: null,
            mealType: _selectedMealType,
            analysis: _analysis,
          );

      ref.read(todayMealsProvider.notifier).refresh();

      if (!mounted) return;
      Haptics.success();

      // Trigger confetti celebration
      setState(() => _showCelebration = true);

      // Award XP for AI scan
      ref.read(gamificationProvider.notifier).addXP(XPEvent.aiScan);

      // Update scan meals mission progress
      final gamState = ref.read(gamificationProvider).valueOrNull;
      if (gamState != null) {
        final scanMission = gamState.dailyMissions
            .where((m) => m.type == MissionType.scanMeals)
            .firstOrNull;
        if (scanMission != null) {
          ref
              .read(gamificationProvider.notifier)
              .updateMissionProgress(
                MissionType.scanMeals,
                scanMission.currentCount + 1,
              );
        }
      }

      // Show motivational message with +30 XP
      final message =
          _motivationalMessages[Random().nextInt(_motivationalMessages.length)];
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, size: 18, color: Colors.white),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  message,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '+30 XP',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.accent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          duration: const Duration(seconds: 2),
        ),
      );

      // Variable rewards check
      final rewardsService = VariableRewardsService();
      final reward = await rewardsService.onScanCompleted(
        scanTime: DateTime.now(),
        confirmDuration: const Duration(seconds: 3), // approximate
        daysSinceLastScan: 0, // simplified for now
      );

      if (reward != null && mounted) {
        await Future.delayed(
          const Duration(milliseconds: 1500),
        ); // wait for confetti to finish
        if (!mounted) return;
        if (reward.type == RewardType.surpriseInsight) {
          SurpriseInsightSheet.show(context, reward);
        } else if (reward.type == RewardType.mysteryBadge) {
          // Show mystery badge overlay
          setState(() {
            _badgeReward = reward;
            _showBadgeOverlay = true;
          });
          // Award XP
          ref.read(gamificationProvider.notifier).addXP(reward.xpReward);
        }
      }

      // Navigate home after celebration delay
      Future.delayed(const Duration(milliseconds: 1800), () {
        if (mounted) context.go('/home');
      });
    } catch (e) {
      if (!mounted) return;
      Haptics.error();
      setState(() => _isSaving = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).commonError),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.destructive,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final analysis = _analysis;
    final proverb = Proverbs.getByKey(analysis.proverbKey);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    // Photo header
                    SliverToBoxAdapter(child: _buildPhotoHeader(analysis)),

                    // Slide-up content
                    SliverToBoxAdapter(
                      child: SlideTransition(
                        position: _slideUpAnimation,
                        child: FadeTransition(
                          opacity: _slideUpController,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
                            child: Text(
                              analysis.mealName,
                              style: GoogleFonts.instrumentSerif(
                                fontSize: 32,
                                color: theme.colorScheme.onSurface,
                                height: 1.1,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Items list
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          final item = analysis.items[index];
                          return AnimatedBuilder(
                            animation: _itemAnimations[index],
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(
                                  0,
                                  20 * (1 - _itemAnimations[index].value),
                                ),
                                child: Opacity(
                                  opacity: _itemAnimations[index].value,
                                  child: child,
                                ),
                              );
                            },
                            child: _buildItemTile(item, isDark),
                          );
                        }, childCount: analysis.items.length),
                      ),
                    ),

                    // Totals
                    SliverToBoxAdapter(
                      child: _buildTotalSection(analysis, isDark),
                    ),

                    // AI tip
                    SliverToBoxAdapter(
                      child: _buildTipCard(analysis.tip, isDark),
                    ),

                    // Proverb
                    SliverToBoxAdapter(child: _buildProverb(proverb)),

                    // Meal type selector
                    SliverToBoxAdapter(child: _buildMealTypeSelector(isDark)),

                    const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  ],
                ),
              ),

              // Bottom actions
              _buildBottomActions(isDark),
            ],
          ),
          // Confetti celebration overlay
          if (_showCelebration)
            Positioned.fill(
              child: CelebrationOverlay(
                onComplete: () {
                  if (mounted) setState(() => _showCelebration = false);
                },
              ),
            ),
          if (_showBadgeOverlay && _badgeReward != null)
            Positioned.fill(
              child: MysteryBadgeOverlay(
                reward: _badgeReward!,
                onDismiss: () {
                  if (mounted) setState(() => _showBadgeOverlay = false);
                },
              ),
            ),
        ],
      ),
    );
  }

  void _showModifySheet() {
    Haptics.light();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Create mutable copies of items for editing
    final editableItems = _analysis.items
        .map(
          (item) => _EditableItem(
            name: item.name,
            quantity: item.quantity,
            calories: item.calories,
            protein: item.protein,
            carbs: item.carbs,
            fat: item.fat,
          ),
        )
        .toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (sheetContext, setSheetState) {
            return Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.85,
              ),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.darkBackground
                    : AppColors.lightBackground,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Handle bar
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkDivider
                          : AppColors.lightDivider,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  // Title
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            AppLocalizations.of(context).analysisModify,
                            style: GoogleFonts.instrumentSerif(
                              fontSize: 24,
                              color: isDark
                                  ? AppColors.darkText
                                  : AppColors.lightText,
                              height: 1.15,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                        // Add item button
                        CupertinoButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            Haptics.light();
                            setSheetState(() {
                              editableItems.add(
                                _EditableItem(
                                  name: '',
                                  quantity: '1 portie',
                                  calories: 0,
                                  protein: 0,
                                  carbs: 0,
                                  fat: 0,
                                ),
                              );
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.accent.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  CupertinoIcons.plus,
                                  size: 14,
                                  color: AppColors.accent,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  AppLocalizations.of(context).manualEntryAdd,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.accent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(
                    color: isDark
                        ? AppColors.darkDivider
                        : AppColors.lightDivider,
                    height: 1,
                  ),
                  // Editable items list
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                      itemCount: editableItems.length,
                      itemBuilder: (context, index) {
                        final item = editableItems[index];
                        return _buildEditableItemCard(
                          item: item,
                          index: index,
                          isDark: isDark,
                          onDelete: editableItems.length > 1
                              ? () {
                                  Haptics.light();
                                  setSheetState(() {
                                    editableItems.removeAt(index);
                                  });
                                }
                              : null,
                          onChanged: () => setSheetState(() {}),
                        );
                      },
                    ),
                  ),
                  // Save button
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      12,
                      20,
                      MediaQuery.of(context).padding.bottom + 12,
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: isDark
                              ? AppColors.darkDivider
                              : AppColors.lightDivider,
                          width: 0.5,
                        ),
                      ),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          // Validate: at least one item with a name
                          final validItems = editableItems
                              .where((item) => item.name.trim().isNotEmpty)
                              .toList();
                          if (validItems.isEmpty) {
                            Haptics.error();
                            return;
                          }

                          Haptics.success();

                          final newItems = validItems
                              .map(
                                (e) => AnalyzedItem(
                                  name: e.name.trim(),
                                  quantity: e.quantity.trim().isEmpty
                                      ? '1 portie'
                                      : e.quantity.trim(),
                                  calories: e.calories.clamp(0, 5000),
                                  protein: e.protein.clamp(0, 500),
                                  carbs: e.carbs.clamp(0, 500),
                                  fat: e.fat.clamp(0, 300),
                                ),
                              )
                              .toList();

                          final totalCal = newItems.fold<int>(
                            0,
                            (sum, item) => sum + item.calories,
                          );
                          final totalProt = newItems.fold<double>(
                            0,
                            (sum, item) => sum + item.protein,
                          );
                          final totalCarbs = newItems.fold<double>(
                            0,
                            (sum, item) => sum + item.carbs,
                          );
                          final totalFat = newItems.fold<double>(
                            0,
                            (sum, item) => sum + item.fat,
                          );

                          setState(() {
                            _analysis = FoodAnalysis(
                              mealName: _analysis.mealName,
                              items: newItems,
                              totalCalories: totalCal,
                              totalProtein: totalProt,
                              totalCarbs: totalCarbs,
                              totalFat: totalFat,
                              healthScore: _analysis.healthScore,
                              tip: _analysis.tip,
                              proverbKey: _analysis.proverbKey,
                            );

                            // Rebuild stagger animations for new item count
                            _staggerController.dispose();
                            _itemAnimations.clear();
                            final totalItems = newItems.length;
                            final totalDuration = 300 + (totalItems * 100);
                            _staggerController = AnimationController(
                              vsync: this,
                              duration: Duration(milliseconds: totalDuration),
                            );
                            for (int i = 0; i < totalItems; i++) {
                              final startFraction = (i * 100) / totalDuration;
                              final endFraction = min(
                                1.0,
                                ((i * 100) + 300) / totalDuration,
                              );
                              _itemAnimations.add(
                                CurvedAnimation(
                                  parent: _staggerController,
                                  curve: Interval(
                                    startFraction,
                                    endFraction,
                                    curve: Curves.easeOutCubic,
                                  ),
                                ),
                              );
                            }
                            _staggerController.forward();
                          });

                          Navigator.of(sheetContext).pop();
                        },
                        child: Text(
                          AppLocalizations.of(context).analysisAddToJournal,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEditableItemCard({
    required _EditableItem item,
    required int index,
    required bool isDark,
    required VoidCallback? onDelete,
    required VoidCallback onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name row with delete button
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  initialValue: item.name,
                  decoration: InputDecoration(
                    hintText: AppLocalizations.of(
                      context,
                    ).manualEntryFoodNameHint,
                    filled: true,
                    fillColor: isDark ? AppColors.darkSurface : Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    isDense: true,
                  ),
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                  ),
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: (v) {
                    item.name = v;
                    onChanged();
                  },
                ),
              ),
              if (onDelete != null) ...[
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: onDelete,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.destructive.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      CupertinoIcons.trash,
                      size: 15,
                      color: AppColors.destructive,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),
          // Calories
          _buildMacroField(
            label: AppLocalizations.of(context).manualEntryCalories,
            value: item.calories.toString(),
            isDark: isDark,
            onChanged: (v) {
              item.calories = int.tryParse(v) ?? 0;
              onChanged();
            },
          ),
          const SizedBox(height: 8),
          // Macros row
          Row(
            children: [
              Expanded(
                child: _buildMacroField(
                  label: AppLocalizations.of(context).manualEntryProtein,
                  value: item.protein.toStringAsFixed(1),
                  isDark: isDark,
                  onChanged: (v) {
                    item.protein = double.tryParse(v) ?? 0;
                    onChanged();
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMacroField(
                  label: AppLocalizations.of(context).manualEntryCarbs,
                  value: item.carbs.toStringAsFixed(1),
                  isDark: isDark,
                  onChanged: (v) {
                    item.carbs = double.tryParse(v) ?? 0;
                    onChanged();
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMacroField(
                  label: AppLocalizations.of(context).manualEntryFat,
                  value: item.fat.toStringAsFixed(1),
                  isDark: isDark,
                  onChanged: (v) {
                    item.fat = double.tryParse(v) ?? 0;
                    onChanged();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMacroField({
    required String label,
    required String value,
    required bool isDark,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
            letterSpacing: -0.1,
          ),
        ),
        const SizedBox(height: 4),
        TextFormField(
          initialValue: value,
          decoration: InputDecoration(
            filled: true,
            fillColor: isDark ? AppColors.darkSurface : Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            isDense: true,
          ),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isDark ? AppColors.darkText : AppColors.lightText,
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildPhotoHeader(FoodAnalysis analysis) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(24),
          ),
          child: Image.memory(
            widget.imageBytes,
            width: double.infinity,
            height: 300,
            fit: BoxFit.cover,
          ),
        ),
        // Gradient overlay
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 120,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.5),
                  Colors.transparent,
                ],
              ),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(24),
              ),
            ),
          ),
        ),
        // Back button
        Positioned(
          top: MediaQuery.of(context).padding.top + 8,
          left: 12,
          child: GestureDetector(
            onTap: () {
              Haptics.light();
              context.pop();
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                CupertinoIcons.back,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ),
        // Health score badge
        Positioned(
          top: MediaQuery.of(context).padding.top + 8,
          right: 16,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.all(4),
            child: HealthScoreBadge(score: analysis.healthScore, size: 44),
          ),
        ),
      ],
    );
  }

  Widget _buildItemTile(AnalyzedItem item, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.3,
                    color: isDark ? AppColors.darkText : AppColors.lightText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.quantity,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                    letterSpacing: -0.1,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${item.calories} kcal',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.accent,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'P:${item.protein.toStringAsFixed(0)}  C:${item.carbs.toStringAsFixed(0)}  G:${item.fat.toStringAsFixed(0)}',
                style: TextStyle(
                  fontSize: 11,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTotalSection(FoodAnalysis analysis, bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: AppColors.accentGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withValues(alpha: 0.25),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          children: [
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: analysis.totalCalories),
              duration: const Duration(milliseconds: 1200),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) {
                return Text(
                  '$value',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -2,
                    height: 1.0,
                  ),
                );
              },
            ),
            Text(
              AppLocalizations.of(context).analysisKilocalories,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: Colors.white70,
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _MacroChip(
                  label: AppLocalizations.of(context).analysisProtein,
                  value: '${analysis.totalProtein.toStringAsFixed(1)}g',
                ),
                const SizedBox(width: 10),
                _MacroChip(
                  label: AppLocalizations.of(context).analysisCarbs,
                  value: '${analysis.totalCarbs.toStringAsFixed(1)}g',
                ),
                const SizedBox(width: 10),
                _MacroChip(
                  label: AppLocalizations.of(context).analysisFat,
                  value: '${analysis.totalFat.toStringAsFixed(1)}g',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard(String tip, bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.accent.withValues(alpha: 0.08)
              : AppColors.accentSurface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.lightbulb, size: 18, color: AppColors.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context).analysisTipTitle,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.accent,
                      letterSpacing: -0.1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    tip,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: isDark ? AppColors.darkText : AppColors.lightText,
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProverb(Proverb proverb) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
      child: Column(
        children: [
          Text(
            '\u201E${proverb.latin}\u201D',
            style: GoogleFonts.cormorantGaramond(
              fontSize: 15,
              fontStyle: FontStyle.italic,
              color: AppColors.accent,
              letterSpacing: 0.2,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            AppLocalizations.of(context).proverbTranslation(proverb.key),
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.5),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildMealTypeSelector(bool isDark) {
    final mealTypes = [
      AppConstants.micDejun,
      AppConstants.pranz,
      AppConstants.cina,
      AppConstants.gustare,
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).analysisMealType,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: mealTypes.map((type) {
              final isSelected = _selectedMealType == type;
              return ChoiceChip(
                label: Text(
                  type,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? Colors.white : null,
                    letterSpacing: -0.2,
                  ),
                ),
                selected: isSelected,
                selectedColor: AppColors.accent,
                backgroundColor: isDark
                    ? AppColors.darkSurface
                    : AppColors.lightSurface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                side: BorderSide(
                  color: isSelected
                      ? AppColors.accent
                      : (isDark
                            ? AppColors.darkDivider
                            : AppColors.lightDivider),
                ),
                onSelected: (selected) {
                  if (selected) {
                    Haptics.selection();
                    setState(() => _selectedMealType = type);
                  }
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions(bool isDark) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkBackground.withValues(alpha: 0.9)
            : Colors.white.withValues(alpha: 0.95),
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
            width: 0.5,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _addToJournal,
              child: _isSaving
                  ? const CupertinoActivityIndicator(color: Colors.white)
                  : Text(AppLocalizations.of(context).analysisAddToJournal),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CupertinoButton(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                onPressed: _showModifySheet,
                child: Text(
                  AppLocalizations.of(context).analysisModify,
                  style: const TextStyle(fontSize: 14, color: AppColors.accent),
                ),
              ),
              Container(
                width: 1,
                height: 16,
                color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
              ),
              CupertinoButton(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                onPressed: () {
                  Haptics.light();
                  context.pop();
                },
                child: Text(
                  AppLocalizations.of(context).analysisRetakePhoto,
                  style: const TextStyle(fontSize: 14, color: AppColors.accent),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EditableItem {
  String name;
  String quantity;
  int calories;
  double protein;
  double carbs;
  double fat;

  _EditableItem({
    required this.name,
    required this.quantity,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });
}

class _MacroChip extends StatelessWidget {
  final String label;
  final String value;

  const _MacroChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}
