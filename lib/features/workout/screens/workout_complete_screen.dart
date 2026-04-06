import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vita_cal/l10n/app_localizations.dart';

class WorkoutCompleteScreen extends StatelessWidget {
  final String workoutName;
  final int duration;
  final int exerciseCount;
  final int totalSets;
  final double totalVolume;
  final int estimatedCalories;

  const WorkoutCompleteScreen({
    super.key,
    required this.workoutName,
    required this.duration,
    required this.exerciseCount,
    required this.totalSets,
    required this.totalVolume,
    required this.estimatedCalories,
  });

  String _formatDuration(int seconds) {
    final m = seconds ~/ 60;
    return '$m';
  }

  String _formatVolume(double volume) {
    if (volume >= 1000) return '${(volume / 1000).toStringAsFixed(1)}K';
    return volume.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: const Color(0xFF0D0F13),
        body: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 2),

              // Animated check icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF464B65).withValues(alpha: 0.2),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.check_circle,
                  size: 64,
                  color: Color(0xFF464B65),
                ),
              ),
              const SizedBox(height: 24),

              // Title
              Text(
                l10n.workoutCompleteTitle,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),

              // Subtitle
              Text(
                '$workoutName \u00b7 ${l10n.workoutMinutes(int.parse(_formatDuration(duration)))}',
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF888888),
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              // Stats grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111318),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          _StatTile(
                            label: l10n.workoutExercises,
                            value: '$exerciseCount',
                          ),
                          _StatTile(
                            label: l10n.workoutSets,
                            value: '$totalSets',
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _StatTile(
                            label: l10n.workoutVolume,
                            value: '${_formatVolume(totalVolume)} kg',
                          ),
                          _StatTile(
                            label: l10n.workoutCalories,
                            value: '~$estimatedCalories',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(flex: 3),

              // Save button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: GestureDetector(
                  onTap: () {
                    if (context.mounted) {
                      context.go('/gym');
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFF464B65),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      l10n.workoutSave,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),

              // Review button
              TextButton(
                onPressed: () {
                  if (context.mounted) {
                    context.go('/gym');
                  }
                },
                child: Text(
                  l10n.workoutReview,
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF464B65),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF888888),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
