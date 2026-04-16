import 'package:flutter/material.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

enum EmptyStateType {
  noMealsToday,
  firstDay,
  noRecipeResults,
  insufficientWellnessData,
  noFriends,
  noBadges,
  noWeight,
  noWorkout,
}

class EmptyStateWidget extends StatefulWidget {
  final EmptyStateType type;
  final String? userName;
  final VoidCallback? onAction;
  final int? progressCurrent;
  final int? progressTotal;

  const EmptyStateWidget({
    super.key,
    required this.type,
    this.userName,
    this.onAction,
    this.progressCurrent,
    this.progressTotal,
  });

  @override
  State<EmptyStateWidget> createState() => _EmptyStateWidgetState();
}

class _EmptyStateWidgetState extends State<EmptyStateWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathController;
  late final Animation<double> _breathAnimation;

  @override
  void initState() {
    super.initState();
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
    _breathAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _breathController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _breathController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final config = _getConfig();
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ScaleTransition(
            scale: _breathAnimation,
            child: Icon(
              config.iconData,
              size: 56,
              color: AppColors.accent,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            config.title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: theme.colorScheme.onSurface,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            config.subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              color: theme.textTheme.bodySmall?.color,
              height: 1.4,
            ),
          ),
          if (widget.progressCurrent != null &&
              widget.progressTotal != null &&
              widget.progressTotal! > 0) ...[
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: (widget.progressCurrent ?? 0) / (widget.progressTotal ?? 1),
                backgroundColor: theme.dividerColor,
                valueColor: const AlwaysStoppedAnimation(AppColors.accent),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${widget.progressCurrent ?? 0}/${widget.progressTotal ?? 0}',
              style: TextStyle(
                fontSize: 13,
                color: theme.textTheme.bodySmall?.color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          if (config.buttonText != null && widget.onAction != null) ...[
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: AppColors.accentGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: MaterialButton(
                  onPressed: widget.onAction,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    config.buttonText ?? '',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
          if (config.footerText != null) ...[
            const SizedBox(height: 12),
            Text(
              config.footerText ?? '',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color:
                    theme.textTheme.bodySmall?.color?.withValues(alpha: 0.6),
              ),
            ),
          ],
        ],
      ),
    );
  }

  _EmptyConfig _getConfig() {
    final l10n = AppLocalizations.of(context);
    switch (widget.type) {
      case EmptyStateType.noMealsToday:
        return _EmptyConfig(
          iconData: Icons.restaurant,
          title: l10n.emptyMealsTitle,
          subtitle: l10n.emptyMealsSubtitle,
          buttonText: l10n.emptyMealsButton,
          footerText: l10n.emptyMealsFooter,
        );
      case EmptyStateType.firstDay:
        return _EmptyConfig(
          iconData: Icons.waving_hand,
          title: l10n.emptyFirstDayTitle(widget.userName ?? ''),
          subtitle: l10n.emptyFirstDaySubtitle,
          buttonText: l10n.emptyFirstDayButton,
        );
      case EmptyStateType.noRecipeResults:
        return _EmptyConfig(
          iconData: Icons.search,
          title: l10n.emptyNoRecipeTitle,
          subtitle: l10n.emptyNoRecipeSubtitle,
          buttonText: l10n.emptyNoRecipeButton,
        );
      case EmptyStateType.insufficientWellnessData:
        return _EmptyConfig(
          iconData: Icons.biotech,
          title: l10n.emptyWellnessTitle,
          subtitle: l10n.emptyWellnessSubtitle,
          footerText: l10n.emptyWellnessFooter,
        );
      case EmptyStateType.noFriends:
        return _EmptyConfig(
          iconData: Icons.emoji_events,
          title: l10n.emptyNoFriendsTitle,
          subtitle: l10n.emptyNoFriendsSubtitle,
          buttonText: l10n.emptyNoFriendsButton,
        );
      case EmptyStateType.noBadges:
        return _EmptyConfig(
          iconData: Icons.eco,
          title: l10n.emptyNoBadgesTitle,
          subtitle: l10n.emptyNoBadgesSubtitle,
          buttonText: l10n.emptyNoBadgesButton,
        );
      case EmptyStateType.noWeight:
        return _EmptyConfig(
          iconData: Icons.monitor_weight,
          title: l10n.emptyNoWeightTitle,
          subtitle: l10n.emptyNoWeightSubtitle,
          buttonText: l10n.emptyNoWeightButton,
        );
      case EmptyStateType.noWorkout:
        return _EmptyConfig(
          iconData: Icons.fitness_center,
          title: l10n.emptyNoWorkoutTitle,
          subtitle: l10n.emptyNoWorkoutSubtitle,
          buttonText: l10n.emptyNoWorkoutButton,
        );
    }
  }
}

class _EmptyConfig {
  final IconData iconData;
  final String title;
  final String subtitle;
  final String? buttonText;
  final String? footerText;

  const _EmptyConfig({
    required this.iconData,
    required this.title,
    required this.subtitle,
    this.buttonText,
    this.footerText,
  });
}
