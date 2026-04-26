import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:vita_cal/core/constants/app_constants.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/models/barcode_product.dart';
import 'package:vita_cal/models/food_analysis.dart';
import 'package:vita_cal/providers/providers.dart';

class BarcodeResultScreen extends ConsumerStatefulWidget {
  final BarcodeProduct product;

  const BarcodeResultScreen({super.key, required this.product});

  @override
  ConsumerState<BarcodeResultScreen> createState() =>
      _BarcodeResultScreenState();
}

class _BarcodeResultScreenState extends ConsumerState<BarcodeResultScreen> {
  late String _selectedMealType;
  bool _isSaving = false;
  int _servingCount = 1;

  @override
  void initState() {
    super.initState();
    _selectedMealType = AppConstants.mealTypeFromHour(DateTime.now().hour);
  }

  Future<void> _addToJournal() async {
    setState(() => _isSaving = true);
    Haptics.medium();

    try {
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) {
        throw Exception(AppLocalizations.of(context).analysisUserNotAuth);
      }

      final p = widget.product;
      final baseCal = p.caloriesPerServing ?? p.caloriesPer100g;
      final baseProtein = p.proteinPer100g;
      final baseCarbs = p.carbsPer100g;
      final baseFat = p.fatPer100g;

      final analysis = FoodAnalysis(
        mealName: p.name,
        items: [
          AnalyzedItem(
            name: p.name,
            quantity: _servingCount > 1
                ? '${p.servingSize ?? '100g'} x$_servingCount'
                : p.servingSize ?? '100g',
            calories: baseCal * _servingCount,
            protein: baseProtein * _servingCount,
            carbs: baseCarbs * _servingCount,
            fat: baseFat * _servingCount,
          ),
        ],
        totalCalories: baseCal * _servingCount,
        totalProtein: baseProtein * _servingCount,
        totalCarbs: baseCarbs * _servingCount,
        totalFat: baseFat * _servingCount,
        healthScore: 8,
        tip: '',
        proverbKey: 'mens_sana',
      );

      await ref
          .read(mealRepositoryProvider)
          .addMeal(
            userId: userId,
            photoUrl: p.imageUrl,
            mealType: _selectedMealType,
            analysis: analysis,
          );

      ref.read(todayMealsProvider.notifier).refresh();

      if (!mounted) return;
      Haptics.success();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, size: 18, color: AppColors.accent),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  AppLocalizations.of(context).barcodeProductAdded,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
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

      context.go('/home');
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
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final p = widget.product;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.cameraScanBarcode),
        leading: IconButton(
          tooltip: AppLocalizations.of(context).commonBack,
          icon: const Icon(CupertinoIcons.back),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
        children: [
          // Product image + name
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightCard,
              borderRadius: BorderRadius.circular(20),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 16,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Row(
              children: [
                // Product image
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SizedBox(
                    width: 72,
                    height: 72,
                    child: p.imageUrl != null
                        ? CachedNetworkImage(
                            imageUrl: p.imageUrl!,
                            fit: BoxFit.cover,
                            memCacheHeight: 150,
                            memCacheWidth: 150,
                            fadeInDuration: const Duration(milliseconds: 150),
                            placeholder: (_, _) =>
                                Container(color: AppColors.accentSurface),
                            errorWidget: (_, _, _) => _buildPlaceholder(),
                          )
                        : _buildPlaceholder(),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.4,
                          color: theme.colorScheme.onSurface,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (p.brand != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          p.brand!,
                          style: TextStyle(
                            fontSize: 14,
                            color: theme.textTheme.bodySmall?.color,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                      if (p.quantity != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          p.quantity!,
                          style: TextStyle(
                            fontSize: 13,
                            color: theme.textTheme.bodySmall?.color,
                            letterSpacing: -0.1,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Serving count selector
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightCard,
              borderRadius: BorderRadius.circular(20),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 16,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Row(
              children: [
                Icon(CupertinoIcons.number, size: 18, color: AppColors.accent),
                const SizedBox(width: 10),
                Text(
                  l10n.barcodeServings,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                    letterSpacing: -0.2,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: _servingCount > 1
                      ? () {
                          Haptics.selection();
                          setState(() => _servingCount--);
                        }
                      : null,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: _servingCount > 1
                          ? AppColors.accent.withValues(alpha: 0.1)
                          : (isDark
                                ? AppColors.darkSurface
                                : AppColors.lightSurface),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      CupertinoIcons.minus,
                      size: 16,
                      color: _servingCount > 1
                          ? AppColors.accent
                          : (isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    '$_servingCount',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: _servingCount < 20
                      ? () {
                          Haptics.selection();
                          setState(() => _servingCount++);
                        }
                      : null,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: _servingCount < 20
                          ? AppColors.accent.withValues(alpha: 0.1)
                          : (isDark
                                ? AppColors.darkSurface
                                : AppColors.lightSurface),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      CupertinoIcons.plus,
                      size: 16,
                      color: _servingCount < 20
                          ? AppColors.accent
                          : (isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Nutrition card
          Container(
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
                Text(
                  '${p.caloriesPer100g * _servingCount}',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -2,
                    height: 1.0,
                  ),
                ),
                Text(
                  _servingCount > 1
                      ? 'kcal (${p.caloriesPer100g} x $_servingCount)'
                      : 'kcal / 100g',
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
                    _NutrientChip(
                      label: l10n.analysisProtein,
                      value:
                          '${(p.proteinPer100g * _servingCount).toStringAsFixed(1)}g',
                    ),
                    const SizedBox(width: 10),
                    _NutrientChip(
                      label: l10n.analysisCarbs,
                      value:
                          '${(p.carbsPer100g * _servingCount).toStringAsFixed(1)}g',
                    ),
                    const SizedBox(width: 10),
                    _NutrientChip(
                      label: l10n.analysisFat,
                      value:
                          '${(p.fatPer100g * _servingCount).toStringAsFixed(1)}g',
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (p.servingSize != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.accent.withValues(alpha: 0.08)
                    : AppColors.accentSurface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(
                    CupertinoIcons.cube_box,
                    size: 20,
                    color: AppColors.accent,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${l10n.barcodeServingSize}: ${p.servingSize}',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.onSurface,
                      letterSpacing: -0.2,
                    ),
                  ),
                  if (p.caloriesPerServing != null) ...[
                    const Spacer(),
                    Text(
                      '${p.caloriesPerServing! * _servingCount} kcal',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.accent,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],

          const SizedBox(height: 24),

          // Meal type selector
          Text(
            l10n.analysisMealType,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: theme.textTheme.bodySmall?.color,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children:
                [
                  AppConstants.micDejun,
                  AppConstants.pranz,
                  AppConstants.cina,
                  AppConstants.gustare,
                ].map((type) {
                  final isSelected = _selectedMealType == type;
                  return ChoiceChip(
                    label: Text(
                      type,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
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
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _addToJournal,
              child: _isSaving
                  ? const CupertinoActivityIndicator(color: Colors.white)
                  : Text(l10n.barcodeAddToJournal),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: AppColors.accentSurface,
      child: const Icon(
        CupertinoIcons.barcode,
        size: 28,
        color: AppColors.accent,
      ),
    );
  }
}

class _NutrientChip extends StatelessWidget {
  final String label;
  final String value;

  const _NutrientChip({required this.label, required this.value});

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
