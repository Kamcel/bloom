import 'package:bloom/core/theme/app_colors.dart';
import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_day_chart.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_empty_state.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_metric_card.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/session_history_group.dart';
import 'package:flutter/material.dart';

/// Chart view of history: daily totals, three metric tiles, then the selected day's sessions.
class MovementChartScreen extends StatelessWidget {
  final List<MovementChartDay> days;
  final int selectedIndex;
  final ValueChanged<int>? onDaySelected;
  final String selectedDayTitle; // e.g. "Tuesday, Dec 8"
  final int sessionCount;
  final int totalMinutes;
  final int avgMinutes;
  final List<SessionHistoryRow> selectedRows;
  final VoidCallback? onBack;
  final VoidCallback? onSwitchToList;

  const MovementChartScreen({
    super.key,
    required this.days,
    required this.selectedIndex,
    this.onDaySelected,
    required this.selectedDayTitle,
    required this.sessionCount,
    required this.totalMinutes,
    required this.avgMinutes,
    required this.selectedRows,
    this.onBack,
    this.onSwitchToList,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colors.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: onBack,
          icon: Icon(Icons.chevron_left, color: colors.primary),
        ),
        title: Text('History', style: textTheme.titleLarge),
        actions: [
          IconButton(
            onPressed: onSwitchToList,
            icon: Icon(Icons.list_rounded, color: colors.primary),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppInsets.screenHorizontal),
          children: [
            MovementDayChart(
              days: days,
              selectedIndex: selectedIndex,
              onDaySelected: onDaySelected,
            ),
            const SizedBox(height: AppSpacing.min),
            Row(
              children: [
                Expanded(
                  child: MovementMetricCard(
                    icon: Icons.repeat,
                    iconColor: AppColor.deepLavender,
                    iconBackground: AppColor.softLavender.withValues(
                      alpha: 0.4,
                    ),
                    value: '$sessionCount',
                    unit: 'times',
                    label: 'Sessions',
                  ),
                ),
                const SizedBox(width: AppSpacing.tight),
                Expanded(
                  child: MovementMetricCard(
                    icon: Icons.access_time,
                    iconColor: AppColor.deepLavender,
                    iconBackground: AppColor.softLavender.withValues(
                      alpha: 0.4,
                    ),
                    value: '$totalMinutes',
                    unit: 'min',
                    label: 'Total Time',
                  ),
                ),
                const SizedBox(width: AppSpacing.tight),
                Expanded(
                  child: MovementMetricCard(
                    icon: Icons.timer_outlined,
                    iconColor: AppColor.softSage,
                    iconBackground: AppColor.sageTint,
                    value: '$avgMinutes',
                    unit: 'min',
                    label: 'Avg. Time',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.group),
            Text(selectedDayTitle, style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.min),
            if (selectedRows.isEmpty)
              const SizedBox(height: 240, child: MovementEmptyState())
            else
              SessionHistoryGroup(
                dateLabel: selectedDayTitle,
                rows: selectedRows,
              ),
          ],
        ),
      ),
    );
  }
}
