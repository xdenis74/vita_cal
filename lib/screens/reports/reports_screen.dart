import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vita_cal/core/theme/app_colors.dart';
import 'package:vita_cal/core/utils/haptics.dart';
import 'package:vita_cal/l10n/app_localizations.dart';
import 'package:vita_cal/models/report_data.dart';
import 'package:vita_cal/providers/providers.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  int _tabIndex = 0; // 0 = weekly, 1 = monthly

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final reportAsync = _tabIndex == 0
        ? ref.watch(weeklyReportProvider)
        : ref.watch(monthlyReportProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.reportsTitle,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.4,
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Tab toggle
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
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
                        l10n.reportsWeekly,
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
                        l10n.reportsMonthly,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: _tabIndex == 1 ? Colors.white : null,
                        ),
                      ),
                    ),
                  },
                  onValueChanged: (v) {
                    Haptics.selection();
                    setState(() => _tabIndex = v!);
                  },
                ),
              ),
            ),

            // Content
            Expanded(
              child: reportAsync.when(
                loading: () =>
                    const Center(child: CupertinoActivityIndicator()),
                error: (_, _) => Center(child: Text(l10n.commonError)),
                data: (report) => report.days.isEmpty
                    ? Center(
                        child: Text(
                          l10n.reportsNoData,
                          style: TextStyle(
                            fontSize: 15,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        ),
                      )
                    : _ReportContent(report: report, isWeekly: _tabIndex == 0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Report Content ──

class _ReportContent extends ConsumerWidget {
  final ReportData report;
  final bool isWeekly;

  const _ReportContent({required this.report, required this.isWeekly});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final profile = ref.watch(profileProvider).valueOrNull;
    final calorieTarget = profile?.dailyCalorieTarget ?? 2000;

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
      children: [
        // ── Summary Stats ──
        _SummaryRow(report: report, calorieTarget: calorieTarget),

        const SizedBox(height: 20),

        // ── Trend Card ──
        _TrendCard(report: report, isWeekly: isWeekly),

        const SizedBox(height: 20),

        // ── Calorie Chart ──
        _ChartCard(
          isDark: isDark,
          title: l10n.reportsCaloriesPerDay,
          child: SizedBox(
            height: 200,
            child: isWeekly
                ? _WeeklyBarChart(
                    days: report.days,
                    calorieTarget: calorieTarget,
                  )
                : _MonthlyLineChart(
                    days: report.days,
                    calorieTarget: calorieTarget,
                  ),
          ),
        ),

        const SizedBox(height: 20),

        // ── Macro Breakdown ──
        _ChartCard(
          isDark: isDark,
          title: l10n.reportsMacroBreakdown,
          child: SizedBox(
            height: 200,
            child: _MacroPieChart(
              protein: report.averageProtein,
              carbs: report.averageCarbs,
              fat: report.averageFat,
            ),
          ),
        ),

        const SizedBox(height: 20),

        // ── Insights ──
        if (report.insights.isNotEmpty) ...[
          Text(
            l10n.reportsInsights,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 10),
          ...report.insights.map(
            (insight) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _InsightCard(insight: insight, isDark: isDark),
            ),
          ),
        ],
      ],
    );
  }
}

// ── Summary Row ──

class _SummaryRow extends StatelessWidget {
  final ReportData report;
  final int calorieTarget;

  const _SummaryRow({required this.report, required this.calorieTarget});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        Expanded(
          child: _StatMiniCard(
            isDark: isDark,
            label: l10n.reportsAverageCalories,
            value: '${report.averageCalories.round()}',
            subtitle: 'kcal',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatMiniCard(
            isDark: isDark,
            label: l10n.reportsTotalMeals,
            value: '${report.totalMealsLogged}',
            subtitle: null,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatMiniCard(
            isDark: isDark,
            label: l10n.reportsDaysLogged,
            value: '${report.daysWithMeals}/${report.periodDays}',
            subtitle: null,
          ),
        ),
      ],
    );
  }
}

class _StatMiniCard extends StatelessWidget {
  final bool isDark;
  final String label;
  final String value;
  final String? subtitle;

  const _StatMiniCard({
    required this.isDark,
    required this.label,
    required this.value,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.instrumentSerif(
              fontSize: 24,
              height: 1.1,
              letterSpacing: -0.3,
            ),
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              style: TextStyle(
                fontSize: 11,
                color: AppColors.accent,
                fontWeight: FontWeight.w600,
              ),
            ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Trend Card ──

class _TrendCard extends StatelessWidget {
  final ReportData report;
  final bool isWeekly;

  const _TrendCard({required this.report, required this.isWeekly});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final diff = report.averageCalories - report.previousPeriodAverage;
    final hasPrevious = report.previousPeriodAverage > 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              report.trendUp ? Icons.trending_up : Icons.trending_down,
              color: AppColors.accent,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hasPrevious
                      ? '${diff > 0 ? '+' : ''}${diff.round()} kcal'
                      : l10n.reportsNoData,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                  ),
                ),
                Text(
                  isWeekly
                      ? l10n.reportsVsPreviousWeek
                      : l10n.reportsVsPreviousMonth,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Chart Card Container ──

class _ChartCard extends StatelessWidget {
  final bool isDark;
  final String title;
  final Widget child;

  const _ChartCard({
    required this.isDark,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

// ── Weekly Bar Chart ──

class _WeeklyBarChart extends StatelessWidget {
  final List<DailyCalories> days;
  final int calorieTarget;

  const _WeeklyBarChart({required this.days, required this.calorieTarget});

  @override
  Widget build(BuildContext context) {
    final dayFormat = DateFormat('E');
    final maxCal =
        days
            .fold<int>(calorieTarget, (m, d) => d.calories > m ? d.calories : m)
            .toDouble() *
        1.15;

    return BarChart(
      BarChartData(
        maxY: maxCal,
        barGroups: days.asMap().entries.map((entry) {
          return BarChartGroupData(
            x: entry.key,
            barRods: [
              BarChartRodData(
                toY: entry.value.calories.toDouble(),
                color: AppColors.accent,
                width: 24,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                ),
              ),
            ],
          );
        }).toList(),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx < 0 || idx >= days.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    dayFormat.format(days[idx].date).substring(0, 2),
                    style: const TextStyle(fontSize: 11),
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (value, meta) {
                return Text(
                  '${value.toInt()}',
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: maxCal / 4,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.grey.withValues(alpha: 0.15),
            strokeWidth: 1,
          ),
        ),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            HorizontalLine(
              y: calorieTarget.toDouble(),
              color: AppColors.accent.withValues(alpha: 0.4),
              strokeWidth: 2,
              dashArray: [6, 4],
            ),
          ],
        ),
        barTouchData: BarTouchData(
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              return BarTooltipItem(
                '${rod.toY.toInt()} kcal',
                const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ── Monthly Line Chart ──

class _MonthlyLineChart extends StatelessWidget {
  final List<DailyCalories> days;
  final int calorieTarget;

  const _MonthlyLineChart({required this.days, required this.calorieTarget});

  @override
  Widget build(BuildContext context) {
    if (days.isEmpty) return const SizedBox.shrink();

    final maxCal =
        days
            .fold<int>(calorieTarget, (m, d) => d.calories > m ? d.calories : m)
            .toDouble() *
        1.15;

    final spots = days
        .asMap()
        .entries
        .map((e) => FlSpot(e.key.toDouble(), e.value.calories.toDouble()))
        .toList();

    return LineChart(
      LineChartData(
        maxY: maxCal,
        minY: 0,
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            curveSmoothness: 0.3,
            color: AppColors.accent,
            barWidth: 2.5,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, bar, index) => FlDotCirclePainter(
                radius: 3,
                color: AppColors.accent,
                strokeWidth: 1.5,
                strokeColor: Colors.white,
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.accent.withValues(alpha: 0.08),
            ),
          ),
        ],
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: (days.length / 5).ceilToDouble(),
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx < 0 || idx >= days.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    '${days[idx].date.day}',
                    style: const TextStyle(fontSize: 10),
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (value, meta) {
                return Text(
                  '${value.toInt()}',
                  style: const TextStyle(fontSize: 10),
                );
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: maxCal / 4,
          getDrawingHorizontalLine: (value) => FlLine(
            color: Colors.grey.withValues(alpha: 0.15),
            strokeWidth: 1,
          ),
        ),
        extraLinesData: ExtraLinesData(
          horizontalLines: [
            HorizontalLine(
              y: calorieTarget.toDouble(),
              color: AppColors.accent.withValues(alpha: 0.4),
              strokeWidth: 2,
              dashArray: [6, 4],
            ),
          ],
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (spots) => spots.map((s) {
              return LineTooltipItem(
                '${s.y.toInt()} kcal',
                const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

// ── Macro Pie Chart ──

class _MacroPieChart extends StatelessWidget {
  final double protein;
  final double carbs;
  final double fat;

  const _MacroPieChart({
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final total = protein + carbs + fat;
    if (total == 0) return const SizedBox.shrink();

    final pPct = (protein / total * 100).round();
    final cPct = (carbs / total * 100).round();
    final fPct = (fat / total * 100).round();

    return Row(
      children: [
        Expanded(
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 30,
              sections: [
                PieChartSectionData(
                  value: protein,
                  color: AppColors.accent,
                  title: '$pPct%',
                  titleStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  radius: 50,
                ),
                PieChartSectionData(
                  value: carbs,
                  color: const Color(0xFFD4A843),
                  title: '$cPct%',
                  titleStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  radius: 50,
                ),
                PieChartSectionData(
                  value: fat,
                  color: const Color(0xFFCC6655),
                  title: '$fPct%',
                  titleStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  radius: 50,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _LegendItem(
              color: AppColors.accent,
              label: l10n.macroProtein,
              value: '${protein.round()}g',
            ),
            const SizedBox(height: 8),
            _LegendItem(
              color: const Color(0xFFD4A843),
              label: l10n.macroCarbs,
              value: '${carbs.round()}g',
            ),
            const SizedBox(height: 8),
            _LegendItem(
              color: const Color(0xFFCC6655),
              label: l10n.macroFat,
              value: '${fat.round()}g',
            ),
          ],
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final String value;

  const _LegendItem({
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          '$label $value',
          style: const TextStyle(fontSize: 13, letterSpacing: -0.2),
        ),
      ],
    );
  }
}

// ── Insight Card ──

class _InsightCard extends StatelessWidget {
  final Insight insight;
  final bool isDark;

  const _InsightCard({required this.insight, required this.isDark});

  Color get _borderColor {
    switch (insight.type) {
      case InsightType.positive:
        return const Color(0xFF4CAF50);
      case InsightType.neutral:
        return const Color(0xFFFFB74D);
      case InsightType.warning:
        return const Color(0xFFCC6655);
    }
  }

  String _getText(AppLocalizations l10n) {
    switch (insight.key) {
      case 'great_consistency':
        return l10n.insightGreatConsistency;
      case 'low_logging':
        return l10n.insightLowLogging;
      case 'weekend_more':
        return l10n.insightWeekendMore;
      case 'calories_on_target':
        return l10n.insightCaloriesOnTarget;
      case 'calories_over':
        return l10n.insightCaloriesOver;
      case 'protein_low':
        return l10n.insightProteinLow;
      case 'fat_high':
        return l10n.insightFatHigh;
      case 'improving_trend':
        return l10n.insightImprovingTrend;
      default:
        return insight.key;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: _borderColor.withValues(alpha: 0.4),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Icon(insight.icon, color: _borderColor, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _getText(l10n),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: -0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
