import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:vita_cal/core/constants/app_constants.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/models/food_analysis.dart';
import 'package:vita_cal/providers/providers.dart';

class ManualEntryScreen extends ConsumerStatefulWidget {
  const ManualEntryScreen({super.key});

  @override
  ConsumerState<ManualEntryScreen> createState() => _ManualEntryScreenState();
}

class _ManualEntryScreenState extends ConsumerState<ManualEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatController = TextEditingController();

  late String _selectedMealType;
  bool _isSaving = false;
  bool _isEstimating = false;
  bool _wasEstimated = false;
  FoodAnalysis? _estimation;

  @override
  void initState() {
    super.initState();
    _selectedMealType = AppConstants.mealTypeFromHour(DateTime.now().hour);
    _caloriesController.addListener(_onCaloriesChanged);
  }

  void _onCaloriesChanged() {
    // Trigger rebuild to show/hide high calorie warning
    setState(() {});
  }

  @override
  void dispose() {
    _caloriesController.removeListener(_onCaloriesChanged);
    _nameController.dispose();
    _quantityController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    super.dispose();
  }

  Future<void> _estimate() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    setState(() => _isEstimating = true);
    Haptics.medium();

    try {
      final analysis = await ref
          .read(mealRepositoryProvider)
          .estimateFromText(name);

      if (!mounted) return;

      setState(() {
        _estimation = analysis;
        _wasEstimated = true;
        _isEstimating = false;
        _caloriesController.text = analysis.totalCalories.toString();
        _proteinController.text = analysis.totalProtein.toStringAsFixed(1);
        _carbsController.text = analysis.totalCarbs.toStringAsFixed(1);
        _fatController.text = analysis.totalFat.toStringAsFixed(1);
        if (analysis.items.isNotEmpty) {
          _quantityController.text = analysis.items.first.quantity;
        }
      });

      Haptics.success();
    } catch (e) {
      if (!mounted) return;
      setState(() => _isEstimating = false);
      Haptics.error();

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

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);

    if (_nameController.text.trim().isEmpty) {
      _formKey.currentState?.validate();
      return;
    }

    // Validate all fields before saving
    if (!(_formKey.currentState?.validate() ?? false)) {
      Haptics.error();
      return;
    }

    // If no estimation and no calories entered, estimate first
    final hasCals =
        _caloriesController.text.trim().isNotEmpty &&
        (int.tryParse(_caloriesController.text.trim()) ?? 0) > 0;
    if (!hasCals && !_wasEstimated) {
      await _estimate();
      if (!_wasEstimated) return; // estimation failed
    }

    if (!mounted) return;
    setState(() => _isSaving = true);
    Haptics.medium();

    try {
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) throw Exception(l10n.analysisUserNotAuth);

      final calories = int.tryParse(_caloriesController.text) ?? 0;
      final protein = double.tryParse(_proteinController.text) ?? 0;
      final carbs = double.tryParse(_carbsController.text) ?? 0;
      final fat = double.tryParse(_fatController.text) ?? 0;

      final analysis =
          _estimation ??
          FoodAnalysis(
            mealName: _nameController.text.trim(),
            items: [
              AnalyzedItem(
                name: _nameController.text.trim(),
                quantity: _quantityController.text.trim().isEmpty
                    ? AppLocalizations.of(context).servingsLabel(1)
                    : _quantityController.text.trim(),
                calories: calories,
                protein: protein,
                carbs: carbs,
                fat: fat,
              ),
            ],
            totalCalories: calories,
            totalProtein: protein,
            totalCarbs: carbs,
            totalFat: fat,
            healthScore: 8,
            tip: '',
            proverbKey: 'faber_est',
          );

      // Use estimated values if user modified the fields
      final finalAnalysis = FoodAnalysis(
        mealName: _nameController.text.trim(),
        items: analysis.items,
        totalCalories: calories,
        totalProtein: protein,
        totalCarbs: carbs,
        totalFat: fat,
        healthScore: analysis.healthScore,
        tip: analysis.tip,
        proverbKey: analysis.proverbKey,
      );

      await ref
          .read(mealRepositoryProvider)
          .addMeal(
            userId: userId,
            photoUrl: null,
            mealType: _selectedMealType,
            analysis: finalAnalysis,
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
                  AppLocalizations.of(context).manualEntrySuccess,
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

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.manualEntryTitle),
        leading: IconButton(
          tooltip: AppLocalizations.of(context).commonBack,
          icon: const Icon(CupertinoIcons.back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
          children: [
            // Food name - prominent
            Text(
              l10n.manualEntryFoodName,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.4,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: l10n.manualEntryFoodNameHint,
                filled: true,
                fillColor: isDark
                    ? AppColors.darkSurface
                    : AppColors.lightSurface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                suffixIcon: _nameController.text.trim().isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          CupertinoIcons.xmark_circle_fill,
                          size: 18,
                        ),
                        onPressed: () {
                          _nameController.clear();
                          setState(() {
                            _wasEstimated = false;
                            _estimation = null;
                          });
                        },
                      )
                    : null,
              ),
              style: TextStyle(
                fontSize: 17,
                color: theme.colorScheme.onSurface,
                letterSpacing: -0.3,
              ),
              textCapitalization: TextCapitalization.sentences,
              onChanged: (_) => setState(() {
                _wasEstimated = false;
                _estimation = null;
              }),
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? l10n.manualEntryRequiredField
                  : null,
            ),

            const SizedBox(height: 16),

            // Estimate button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                onPressed: _isEstimating || _nameController.text.trim().isEmpty
                    ? null
                    : _estimate,
                icon: _isEstimating
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.accent,
                        ),
                      )
                    : const Icon(CupertinoIcons.wand_stars, size: 18),
                label: Text(
                  _isEstimating
                      ? l10n.manualEntryEstimating
                      : l10n.manualEntryEstimate,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.accent),
                  foregroundColor: AppColors.accent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            // AI estimated badge
            if (_wasEstimated) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      CupertinoIcons.checkmark_seal_fill,
                      size: 16,
                      color: AppColors.accent,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.manualEntryEstimated,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.accent,
                          letterSpacing: -0.1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 20),

            // Divider with "or fill manually"
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: isDark
                        ? AppColors.darkDivider
                        : AppColors.lightDivider,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    l10n.manualEntryOrManual,
                    style: TextStyle(
                      fontSize: 12,
                      color: theme.textTheme.bodySmall?.color,
                      letterSpacing: -0.1,
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: isDark
                        ? AppColors.darkDivider
                        : AppColors.lightDivider,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Quantity
            _buildField(
              label: l10n.manualEntryQuantity,
              child: TextFormField(
                controller: _quantityController,
                decoration: _inputDecoration(
                  hint: l10n.manualEntryQuantityHint,
                  isDark: isDark,
                ),
                style: TextStyle(color: theme.colorScheme.onSurface),
              ),
            ),

            const SizedBox(height: 16),

            // Calories
            _buildField(
              label: l10n.manualEntryCalories,
              child: TextFormField(
                controller: _caloriesController,
                decoration: _inputDecoration(hint: '0', isDark: isDark),
                style: TextStyle(color: theme.colorScheme.onSurface),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  final val = int.tryParse(v.trim());
                  if (val == null) return l10n.manualEntryInvalidNumber;
                  if (val < 0) return l10n.manualEntryNegativeError;
                  if (val > 5000) return 'Max 5000 kcal';
                  return null;
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
              ),
            ),

            // High calorie warning
            if (_caloriesController.text.trim().isNotEmpty &&
                (int.tryParse(_caloriesController.text.trim()) ?? 0) > 2000)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  children: [
                    Icon(
                      CupertinoIcons.exclamationmark_triangle,
                      size: 14,
                      color: AppColors.healthYellow,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.manualEntryHighCalorieWarning,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.healthYellow,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 16),

            // Macros row
            Row(
              children: [
                Expanded(
                  child: _buildField(
                    label: l10n.manualEntryProtein,
                    child: TextFormField(
                      controller: _proteinController,
                      decoration: _inputDecoration(hint: '0', isDark: isDark),
                      style: TextStyle(color: theme.colorScheme.onSurface),
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return null;
                        final val = double.tryParse(v.trim());
                        if (val == null) return 'Invalid';
                        if (val < 0) return '< 0';
                        if (val > 500) return 'Max 500g';
                        return null;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildField(
                    label: l10n.manualEntryCarbs,
                    child: TextFormField(
                      controller: _carbsController,
                      decoration: _inputDecoration(hint: '0', isDark: isDark),
                      style: TextStyle(color: theme.colorScheme.onSurface),
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return null;
                        final val = double.tryParse(v.trim());
                        if (val == null) return 'Invalid';
                        if (val < 0) return '< 0';
                        if (val > 500) return 'Max 500g';
                        return null;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildField(
                    label: l10n.manualEntryFat,
                    child: TextFormField(
                      controller: _fatController,
                      decoration: _inputDecoration(hint: '0', isDark: isDark),
                      style: TextStyle(color: theme.colorScheme.onSurface),
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return null;
                        final val = double.tryParse(v.trim());
                        if (val == null) return 'Invalid';
                        if (val < 0) return '< 0';
                        if (val > 300) return 'Max 300g';
                        return null;
                      },
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Meal type selector
            _buildField(
              label: l10n.analysisMealType,
              child: Wrap(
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
                            fontSize: 13,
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
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: _isSaving ? null : _save,
              child: _isSaving
                  ? const CupertinoActivityIndicator(color: Colors.white)
                  : Text(l10n.manualEntryAdd),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField({required String label, required Widget child}) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: theme.textTheme.bodySmall?.color,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required bool isDark,
  }) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
}
