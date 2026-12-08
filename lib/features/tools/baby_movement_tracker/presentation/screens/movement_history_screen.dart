import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/movement_empty_state.dart';
import 'package:bloom/features/tools/baby_movement_tracker/presentation/widgets/session_history_group.dart';
import 'package:flutter/material.dart';

/// One day in the history list.
class MovementHistoryDay {
  final String dateLabel; // e.g. "Dec 7"
  final List<SessionHistoryRow> rows;

  const MovementHistoryDay({required this.dateLabel, required this.rows});
}

/// History list of completed sessions grouped by day.
/// Taps open session details (onSessionTap gives day index and row index).
class MovementHistoryScreen extends StatelessWidget {
  final List<MovementHistoryDay> days;
  final VoidCallback? onBack;
  final VoidCallback? onSwitchToChart;
  final void Function(int dayIndex, int rowIndex)? onSessionTap;

  const MovementHistoryScreen({
    super.key,
    required this.days,
    this.onBack,
    this.onSwitchToChart,
    this.onSessionTap,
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
            onPressed: onSwitchToChart,
            icon: Icon(Icons.bar_chart_rounded, color: colors.primary),
          ),
        ],
      ),
      body: SafeArea(
        child: days.isEmpty
            ? const MovementEmptyState(message: 'No sessions yet')
            : ListView.separated(
                padding: const EdgeInsets.all(AppInsets.screenHorizontal),
                itemCount: days.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppSpacing.min),
                itemBuilder: (context, dayIndex) {
                  final day = days[dayIndex];
                  return SessionHistoryGroup(
                    dateLabel: day.dateLabel,
                    rows: day.rows,
                    onRowTap: (rowIndex) =>
                        onSessionTap?.call(dayIndex, rowIndex),
                  );
                },
              ),
      ),
    );
  }
}
