import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/models/recipe.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class AddRecipeScreen extends ConsumerStatefulWidget {
  const AddRecipeScreen({super.key});

  @override
  ConsumerState<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends ConsumerState<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _prepTimeController = TextEditingController();
  final _servingsController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatController = TextEditingController();

  final List<_IngredientEntry> _ingredients = [_IngredientEntry()];
  final Set<Key> _newIngredientKeys = {};
  final List<_StepEntry> _steps = [_StepEntry()];
  final Set<Key> _newStepKeys = {};

  String _selectedCategory = 'Mic dejun';
  XFile? _pickedImage;
  bool _isSaving = false;
  bool _isPublic = true;

  static const _categoryOptions = [
    'Mic dejun',
    'Prânz',
    'Cină',
    'Gustări',
    'Desert',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _prepTimeController.dispose();
    _servingsController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    for (final e in _ingredients) { e.dispose(); }
    for (final e in _steps) { e.dispose(); }
    super.dispose();
  }

  Future<void> _pickImage() async {
    Haptics.light();
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
      maxHeight: 1200,
      imageQuality: 85,
    );
    if (image != null) {
      setState(() => _pickedImage = image);
    }
  }

  void _addIngredient() {
    Haptics.light();
    final entry = _IngredientEntry();
    setState(() {
      _ingredients.add(entry);
      _newIngredientKeys.add(entry.key);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _newIngredientKeys.remove(entry.key));
    });
  }

  void _removeIngredient(int index) {
    if (_ingredients.length <= 1) return;
    Haptics.light();
    setState(() {
      _ingredients[index].dispose();
      _ingredients.removeAt(index);
    });
  }

  void _addStep() {
    Haptics.light();
    final entry = _StepEntry();
    setState(() {
      _steps.add(entry);
      _newStepKeys.add(entry.key);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _newStepKeys.remove(entry.key));
    });
  }

  void _removeStep(int index) {
    if (_steps.length <= 1) return;
    Haptics.light();
    setState(() {
      _steps[index].dispose();
      _steps.removeAt(index);
    });
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final hasIngredients = _ingredients.any(
      (e) => e.nameController.text.trim().isNotEmpty,
    );
    if (!hasIngredients) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).addRecipeAtLeastOneIngredient,
            style: const TextStyle(fontSize: 15, letterSpacing: -0.2),
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    final hasSteps = _steps.any((e) => e.controller.text.trim().isNotEmpty);
    if (!hasSteps) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).addRecipeAtLeastOneStep,
            style: const TextStyle(fontSize: 15, letterSpacing: -0.2),
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      return;
    }

    Haptics.medium();
    setState(() => _isSaving = true);

    try {
      final userId = ref.read(currentUserIdProvider);
      if (userId == null) {
        throw Exception(AppLocalizations.of(context).recipeMustBeAuth);
      }

      final ingredients = _ingredients
          .where((e) => e.nameController.text.trim().isNotEmpty)
          .map((e) {
            final qty = e.quantityController.text.trim();
            final quantity = qty.isEmpty ? '' : '$qty ${e.unit}';
            return RecipeIngredient(
              name: e.nameController.text.trim(),
              quantity: quantity,
            );
          })
          .toList();

      final steps = _steps
          .map((e) => e.controller.text.trim())
          .where((s) => s.isNotEmpty)
          .toList();

      final recipe = Recipe(
        id: '',
        authorId: userId,
        authorName: '',
        title: _titleController.text.trim(),
        photoUrl: null,
        ingredients: ingredients,
        steps: steps,
        prepTimeMinutes: int.tryParse(_prepTimeController.text) ?? 0,
        servings: int.tryParse(_servingsController.text) ?? 1,
        caloriesPerServing: int.tryParse(_caloriesController.text) ?? 0,
        protein: double.tryParse(_proteinController.text) ?? 0,
        carbs: double.tryParse(_carbsController.text) ?? 0,
        fat: double.tryParse(_fatController.text) ?? 0,
        category: _selectedCategory,
        isPublic: _isPublic,
        createdAt: DateTime.now(),
      );

      await ref.read(recipeRepositoryProvider).addRecipe(recipe);
      ref.read(recipesProvider.notifier).refresh();

      if (!mounted) return;

      Haptics.success();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).addRecipeSuccess,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.2,
            ),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.accent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      context.pop();
    } catch (e) {
      if (!mounted) return;
      Haptics.error();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).addRecipeError,
            style: const TextStyle(fontSize: 15, letterSpacing: -0.2),
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final secondaryColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;

    final bottomInset = MediaQuery.viewPaddingOf(context).bottom +
        kBottomNavigationBarHeight +
        10;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.addRecipeTitle,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: isDark ? AppColors.darkBackground : Colors.white,
        padding: EdgeInsets.fromLTRB(20, 10, 20, bottomInset),
        child: SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: _isSaving ? null : _save,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 0,
            ),
            child: _isSaving
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    l10n.addRecipeSave,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.4,
                    ),
                  ),
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          children: [
            // Latin proverb
            Text(
              'Non nobis solum nati sumus',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                fontStyle: FontStyle.italic,
                letterSpacing: -0.4,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              l10n.addRecipeQuote,
              style: TextStyle(
                fontSize: 13,
                fontStyle: FontStyle.italic,
                letterSpacing: -0.1,
                color: secondaryColor,
              ),
            ),
            const SizedBox(height: 24),

            // Title
            _buildSectionLabel(l10n.addRecipeRecipeName),
            const SizedBox(height: 6),
            TextFormField(
              controller: _titleController,
              style: const TextStyle(fontSize: 15, letterSpacing: -0.2),
              decoration: _inputDecoration(l10n.addRecipeRecipeNameHint),
              validator: (v) => v == null || v.trim().isEmpty
                  ? l10n.addRecipeEnterTitle
                  : null,
            ),
            const SizedBox(height: 20),

            // Photo
            _buildSectionLabel(l10n.addRecipePhoto),
            const SizedBox(height: 6),
            if (_pickedImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.file(
                  File(_pickedImage!.path),
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            if (_pickedImage != null) const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(CupertinoIcons.camera, size: 18),
              label: Text(
                _pickedImage == null
                    ? l10n.addRecipeChoosePhoto
                    : l10n.addRecipeChangePhoto,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.2,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.accent,
                side: const BorderSide(color: AppColors.accent, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Ingredients
            _buildSectionLabel(l10n.addRecipeIngredients),
            const SizedBox(height: 10),
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _ingredients.length,
              onReorder: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) newIndex -= 1;
                  final item = _ingredients.removeAt(oldIndex);
                  _ingredients.insert(newIndex, item);
                });
              },
              proxyDecorator: (child, index, animation) => Material(
                color: Colors.transparent,
                elevation: 8,
                shadowColor: Colors.black38,
                borderRadius: BorderRadius.circular(14),
                child: child,
              ),
              itemBuilder: (context, index) {
                final entry = _ingredients[index];
                final isNew = _newIngredientKeys.contains(entry.key);
                return TweenAnimationBuilder<double>(
                  key: entry.key,
                  tween: Tween(begin: isNew ? 0.0 : 1.0, end: 1.0),
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOutCubic,
                  builder: (ctx, v, child) => Opacity(
                    opacity: v,
                    child: Transform.translate(
                      offset: Offset(0, (1.0 - v) * 14),
                      child: child,
                    ),
                  ),
                  child: _buildIngredientCard(
                    context, index, entry, isDark, l10n,
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _addIngredient,
                icon: const Icon(CupertinoIcons.add, size: 16),
                label: Text(
                  l10n.addRecipeAddIngredient,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.2,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.accent,
                  side: BorderSide(
                    color: AppColors.accent.withValues(alpha: 0.5),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Steps
            _buildSectionLabel(l10n.addRecipeSteps),
            const SizedBox(height: 10),
            ReorderableListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _steps.length,
              onReorder: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) newIndex -= 1;
                  final item = _steps.removeAt(oldIndex);
                  _steps.insert(newIndex, item);
                });
              },
              proxyDecorator: (child, index, animation) => Material(
                color: Colors.transparent,
                elevation: 8,
                shadowColor: Colors.black38,
                borderRadius: BorderRadius.circular(14),
                child: child,
              ),
              itemBuilder: (context, index) {
                final entry = _steps[index];
                final isNew = _newStepKeys.contains(entry.key);
                return TweenAnimationBuilder<double>(
                  key: entry.key,
                  tween: Tween(begin: isNew ? 0.0 : 1.0, end: 1.0),
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOutCubic,
                  builder: (ctx, v, child) => Opacity(
                    opacity: v,
                    child: Transform.translate(
                      offset: Offset(0, (1.0 - v) * 14),
                      child: child,
                    ),
                  ),
                  child: _buildStepCard(context, index, entry, isDark, l10n),
                );
              },
            ),
            const SizedBox(height: 8),
            // Add next step button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _addStep,
                icon: const Icon(CupertinoIcons.add, size: 16),
                label: Text(
                  l10n.addRecipeNextStep,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -0.2,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.accent,
                  side: BorderSide(
                    color: AppColors.accent.withValues(alpha: 0.5),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Prep time + servings row
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionLabel(l10n.addRecipePrepTime),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _prepTimeController,
                        style: const TextStyle(
                          fontSize: 14,
                          letterSpacing: -0.2,
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: _inputDecoration('ex. 30'),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? l10n.addRecipeRequired
                            : null,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionLabel(l10n.addRecipeServingsCount),
                      const SizedBox(height: 6),
                      TextFormField(
                        controller: _servingsController,
                        style: const TextStyle(
                          fontSize: 14,
                          letterSpacing: -0.2,
                        ),
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: _inputDecoration('ex. 4'),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? l10n.addRecipeRequired
                            : null,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Calories
            _buildSectionLabel(l10n.addRecipeCaloriesPerServing),
            const SizedBox(height: 6),
            TextFormField(
              controller: _caloriesController,
              style: const TextStyle(fontSize: 14, letterSpacing: -0.2),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: _inputDecoration('ex. 350'),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? l10n.addRecipeRequired : null,
            ),
            const SizedBox(height: 20),

            // Macros row
            _buildSectionLabel(l10n.addRecipeMacrosPerServing),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _proteinController,
                    style: const TextStyle(fontSize: 14, letterSpacing: -0.2),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: _inputDecoration(l10n.addRecipeProteinG),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: _carbsController,
                    style: const TextStyle(fontSize: 14, letterSpacing: -0.2),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: _inputDecoration(l10n.addRecipeCarbsG),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: _fatController,
                    style: const TextStyle(fontSize: 14, letterSpacing: -0.2),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: _inputDecoration(l10n.addRecipeFatG),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Category
            _buildSectionLabel(l10n.addRecipeCategory),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              items: _categoryOptions
                  .map(
                    (c) => DropdownMenuItem(
                      value: c,
                      child: Text(
                        c,
                        style: const TextStyle(
                          fontSize: 14,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  Haptics.selection();
                  setState(() => _selectedCategory = value);
                }
              },
              decoration: _inputDecoration(null),
              style: TextStyle(
                fontSize: 14,
                letterSpacing: -0.2,
                color: isDark ? AppColors.darkText : AppColors.lightText,
              ),
            ),
            const SizedBox(height: 20),

            // Public toggle
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _isPublic
                      ? AppColors.accent.withValues(alpha: 0.4)
                      : Colors.transparent,
                  width: 1.5,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOutCubic,
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: _isPublic
                          ? AppColors.accent.withValues(alpha: 0.12)
                          : (isDark
                                ? AppColors.darkSurface
                                : AppColors.lightSurface),
                    ),
                    child: Icon(
                      _isPublic ? CupertinoIcons.globe : CupertinoIcons.lock,
                      size: 20,
                      color: _isPublic ? AppColors.accent : secondaryColor,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.socialPublicRecipe,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 2),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: Text(
                            _isPublic
                                ? l10n.socialPublicRecipeDesc
                                : l10n.socialPublicRecipe,
                            key: ValueKey(_isPublic),
                            style: TextStyle(
                              fontSize: 12,
                              color: _isPublic
                                  ? AppColors.accent
                                  : secondaryColor,
                              fontWeight: _isPublic
                                  ? FontWeight.w500
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  CupertinoSwitch(
                    value: _isPublic,
                    activeTrackColor: AppColors.accent,
                    onChanged: (v) {
                      HapticFeedback.selectionClick();
                      setState(() => _isPublic = v);
                    },
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    ),
    );
  }

  Widget _buildStepCard(
    BuildContext context,
    int index,
    _StepEntry entry,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final secondary = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark
              ? AppColors.darkDivider.withValues(alpha: 0.5)
              : AppColors.lightDivider,
          width: 0.8,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          ReorderableDragStartListener(
            index: index,
            child: SizedBox(
              width: 36,
              height: 56,
              child: Icon(
                CupertinoIcons.line_horizontal_3,
                size: 16,
                color: secondary.withValues(alpha: 0.6),
              ),
            ),
          ),
          // Number circle
          Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          // TextField
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 8, 10),
              child: TextFormField(
                controller: entry.controller,
                maxLines: null,
                minLines: 2,
                style: const TextStyle(fontSize: 14, letterSpacing: -0.2),
                decoration: InputDecoration(
                  hintText: l10n.addRecipeDescribeStep,
                  border: InputBorder.none,
                  hintStyle: TextStyle(
                    fontSize: 14,
                    color: secondary,
                    letterSpacing: -0.2,
                  ),
                  contentPadding: EdgeInsets.zero,
                  isDense: true,
                ),
              ),
            ),
          ),
          // Remove / spacer
          if (_steps.length > 1)
            GestureDetector(
              onTap: () => _removeStep(index),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Icon(
                  CupertinoIcons.xmark_circle_fill,
                  size: 20,
                  color: AppColors.destructive.withValues(alpha: 0.7),
                ),
              ),
            )
          else
            const SizedBox(width: 44),
        ],
      ),
    );
  }

  Widget _buildIngredientCard(
    BuildContext context,
    int index,
    _IngredientEntry entry,
    bool isDark,
    AppLocalizations l10n,
  ) {
    final secondary = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark
              ? AppColors.darkDivider.withValues(alpha: 0.5)
              : AppColors.lightDivider,
          width: 0.8,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Row(
        children: [
          // Drag handle
          ReorderableDragStartListener(
            index: index,
            child: SizedBox(
              width: 36,
              height: 52,
              child: Icon(
                CupertinoIcons.line_horizontal_3,
                size: 16,
                color: secondary.withValues(alpha: 0.6),
              ),
            ),
          ),
          // Name field
          Expanded(
            flex: 5,
            child: TextFormField(
              controller: entry.nameController,
              style: const TextStyle(fontSize: 13, letterSpacing: -0.2),
              decoration: InputDecoration(
                hintText: l10n.addRecipeIngredient,
                border: InputBorder.none,
                hintStyle: TextStyle(fontSize: 13, color: secondary),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                isDense: true,
              ),
            ),
          ),
          // Quantity field
          SizedBox(
            width: 56,
            child: TextField(
              controller: entry.quantityController,
              style: const TextStyle(fontSize: 13, letterSpacing: -0.2),
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: l10n.addRecipeQuantity,
                border: InputBorder.none,
                hintStyle: TextStyle(
                  fontSize: 11,
                  color: secondary,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                isDense: true,
              ),
            ),
          ),
          // Unit dropdown
          SizedBox(
            width: 72,
            height: 52,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: entry.unit,
                icon: Icon(
                  CupertinoIcons.chevron_down,
                  size: 11,
                  color: secondary,
                ),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.1,
                  color: isDark ? AppColors.darkText : AppColors.lightText,
                ),
                dropdownColor: isDark
                    ? AppColors.darkCardElevated
                    : AppColors.lightCard,
                borderRadius: BorderRadius.circular(12),
                items: _IngredientEntry.unitOptions
                    .map(
                      (u) => DropdownMenuItem(
                        value: u,
                        child: Text(u),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => entry.unit = v);
                },
              ),
            ),
          ),
          // Remove button
          if (_ingredients.length > 1)
            GestureDetector(
              onTap: () => _removeIngredient(index),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Icon(
                  CupertinoIcons.xmark_circle_fill,
                  size: 20,
                  color: AppColors.destructive.withValues(alpha: 0.7),
                ),
              ),
            )
          else
            const SizedBox(width: 36),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
      ),
    );
  }

  InputDecoration _inputDecoration(String? hint) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontSize: 14,
        letterSpacing: -0.2,
        color: isDark
            ? AppColors.darkTextSecondary
            : AppColors.lightTextSecondary,
      ),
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

class _StepEntry {
  final TextEditingController controller;
  final Key key;
  _StepEntry() : controller = TextEditingController(), key = UniqueKey();
  void dispose() => controller.dispose();
}

class _IngredientEntry {
  final TextEditingController nameController;
  final TextEditingController quantityController;
  String unit = 'g';
  final Key key;

  _IngredientEntry()
      : nameController = TextEditingController(),
        quantityController = TextEditingController(),
        key = UniqueKey();

  void dispose() {
    nameController.dispose();
    quantityController.dispose();
  }

  static const List<String> unitOptions = [
    'g', 'ml', 'buc.', 'lingurița', 'lingura', 'ceasca',
  ];
}
