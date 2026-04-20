import 'dart:async';
import 'package:flutter/material.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class GoalGradientMessage extends StatefulWidget {
  final int caloriesConsumed;
  final int calorieTarget;
  final int proteinConsumed;
  final int proteinTarget;
  final int waterGlasses;
  final int waterTarget;
  final int currentStreak;
  final int completedMissions;
  final int totalMissions;
  final String userGoal; // 'slabesc', 'masa', 'mentin'
  final bool hasLoggedToday;

  const GoalGradientMessage({
    super.key,
    required this.caloriesConsumed,
    required this.calorieTarget,
    required this.proteinConsumed,
    required this.proteinTarget,
    required this.waterGlasses,
    required this.waterTarget,
    required this.currentStreak,
    required this.completedMissions,
    required this.totalMissions,
    required this.userGoal,
    required this.hasLoggedToday,
  });

  @override
  State<GoalGradientMessage> createState() => _GoalGradientMessageState();
}

class _GoalGradientMessageState extends State<GoalGradientMessage> {
  int _currentIndex = 0;
  List<String> _messages = [];
  Timer? _rotationTimer;
  bool _visible = true;
  bool _needsRebuild = true;

  @override
  void initState() {
    super.initState();
    _startRotation();
  }

  @override
  void didUpdateWidget(GoalGradientMessage oldWidget) {
    super.didUpdateWidget(oldWidget);
    _needsRebuild = true;
  }

  @override
  void dispose() {
    _rotationTimer?.cancel();
    super.dispose();
  }

  void _startRotation() {
    _rotationTimer?.cancel();
    _rotationTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _advanceMessage();
    });
  }

  void _advanceMessage() {
    if (_messages.length <= 1) return;
    setState(() => _visible = false);
    Future.delayed(const Duration(milliseconds: 200), () {
      if (!mounted) return;
      setState(() {
        _currentIndex = (_currentIndex + 1) % _messages.length;
        _visible = true;
      });
    });
  }

  void _onTap() {
    _rotationTimer?.cancel();
    _advanceMessage();
    _startRotation();
  }

  List<String> _generateMessages(AppLocalizations l10n) {
    final messages = <String>[];

    // 1. STREAK WARNING (highest priority)
    if (widget.currentStreak > 0 && !widget.hasLoggedToday) {
      final hour = DateTime.now().hour;
      if (hour >= 18) {
        messages.add(
          l10n.goalGradientStreakWarningEvening(widget.currentStreak),
        );
      } else {
        messages.add(l10n.goalGradientStreakWarning(widget.currentStreak));
      }
    }

    // 2. CALORIES
    final caloriesRemaining = widget.calorieTarget - widget.caloriesConsumed;
    final caloriesOver = widget.caloriesConsumed - widget.calorieTarget;
    final percentage = widget.calorieTarget > 0
        ? (widget.caloriesConsumed / widget.calorieTarget * 100)
        : 0.0;

    if (caloriesRemaining == 0 && widget.caloriesConsumed > 0) {
      messages.add(l10n.goalGradientTargetPerfect);
    } else if (widget.caloriesConsumed > widget.calorieTarget) {
      messages.add(l10n.goalGradientOverCalories(caloriesOver));
    } else if (percentage >= 90) {
      messages.add(l10n.goalGradientAlmostLimit(caloriesRemaining));
    } else if (percentage >= 75) {
      messages.add(l10n.goalGradientAlmostDone(caloriesRemaining));
    } else if (percentage >= 50) {
      messages.add(l10n.goalGradientHalfway(caloriesRemaining));
    } else if (percentage >= 25) {
      messages.add(l10n.goalGradientGoingWell(caloriesRemaining));
    } else {
      messages.add(l10n.goalGradientGoodDay(caloriesRemaining));
    }

    // 3. PROTEIN (only if goal is 'masa')
    if (widget.userGoal == 'masa') {
      final proteinRemaining = widget.proteinTarget - widget.proteinConsumed;
      if (proteinRemaining > 0) {
        if (proteinRemaining > 100) {
          messages.add(l10n.goalGradientProtein100(proteinRemaining));
        } else if (proteinRemaining > 60) {
          messages.add(l10n.goalGradientProtein60(proteinRemaining));
        } else if (proteinRemaining > 30) {
          messages.add(l10n.goalGradientProtein30(proteinRemaining));
        } else {
          messages.add(l10n.goalGradientProteinSmall(proteinRemaining));
        }
      }
    }

    // 4. WATER
    final waterRemaining = widget.waterTarget - widget.waterGlasses;
    if (waterRemaining > 0) {
      messages.add(l10n.goalGradientWaterRemaining(waterRemaining));
    } else if (widget.waterGlasses >= widget.waterTarget &&
        widget.waterTarget > 0) {
      messages.add(l10n.goalGradientWaterComplete);
    }

    // 5. MISSIONS
    if (widget.completedMissions == widget.totalMissions &&
        widget.totalMissions > 0) {
      messages.add(l10n.goalGradientAllMissions);
    } else if (widget.completedMissions == widget.totalMissions - 1 &&
        widget.totalMissions > 0) {
      messages.add(
        l10n.goalGradientAlmostPerfect(
          widget.completedMissions,
          widget.totalMissions,
        ),
      );
    }

    if (messages.isEmpty) {
      messages.add(l10n.goalGradientGoodDay(caloriesRemaining));
    }

    return messages;
  }

  @override
  Widget build(BuildContext context) {
    if (_needsRebuild || _messages.isEmpty) {
      final l10n = AppLocalizations.of(context);
      final newMessages = _generateMessages(l10n);
      if (newMessages.length != _messages.length ||
          (newMessages.isNotEmpty &&
              _messages.isNotEmpty &&
              newMessages.first != _messages.first)) {
        _messages = newMessages;
        if (_currentIndex >= _messages.length) {
          _currentIndex = 0;
        }
      }
      _needsRebuild = false;
    }
    if (_messages.isEmpty) return const SizedBox.shrink();

    return GestureDetector(
      onTap: _onTap,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: SizedBox(
          height: 50,
          child: Center(
            child: AnimatedOpacity(
              opacity: _visible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  _messages[_currentIndex],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 1.3,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
