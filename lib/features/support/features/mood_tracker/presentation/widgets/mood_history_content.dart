import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_range.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_summary.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_contribution_grid.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_day_sheet.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_entry_tile.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_month_calendar.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_range_header.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_stat_grid.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_timeline_chart.dart';

import 'package:flutter/material.dart';

/// The success view. Works out what falls inside the chosen period and lays
/// out the sections. Everything it shows is passed in or derived here.
class MoodHistoryContent extends StatelessWidget {
  const MoodHistoryContent({
    super.key,
    required this.entries,
    required this.range,
    required this.onKindChanged,
    required this.onPrevious,
    required this.onNext,
    required this.onDelete,
  });

  final List<MoodEntry> entries;
  final MoodDateRange range;
  final ValueChanged<MoodRangeKind> onKindChanged;
  final VoidCallback onPrevious;
  final VoidCallback? onNext;
  final ValueChanged<MoodEntry> onDelete;

  @override
  Widget build(BuildContext context) {
    // Newest first, limited to the chosen period.
    final inRange =
        entries.where((e) => range.contains(moodEntryDay(e))).toList()
          ..sort((a, b) => b.date.compareTo(a.date));
    final byDate = {for (final e in inRange) e.date: e};
    // The grid and calendar look beyond the chosen period, so they get everything.
    final allByDate = {for (final e in entries) e.date: e};
    void openDay(MoodEntry entry) => showMoodDaySheet(context, entry);

    return ListView(
      padding: const EdgeInsets.only(
        top: AppSpacing.standard,
        bottom: AppSpacing.breathing,
      ),
      children: [
        MoodRangeHeader(
          range: range,
          onKindChanged: onKindChanged,
          onPrevious: onPrevious,
          onNext: onNext,
        ),
        const SizedBox(height: AppSpacing.group),
        // Week: contribution grid. Month: calendar with the mood images.
        if (range.kind == MoodRangeKind.week)
          MoodContributionGrid(
            range: range,
            byDate: allByDate,
            onDayTap: openDay,
          )
        else
          MoodMonthCalendar(range: range, byDate: allByDate, onDayTap: openDay),
        const SizedBox(height: AppSpacing.standard),
        if (inRange.isEmpty)
          const _NothingInThisPeriod()
        else ...[
          MoodStatsGrid(summary: MoodSummary.from(inRange)),
          const SizedBox(height: AppSpacing.standard),
          MoodTimelineChart(range: range, byDate: byDate),
          const SizedBox(height: AppSpacing.group),
          Text('Check-ins', style: context.text.titleLarge),
          const SizedBox(height: AppSpacing.standard),
          for (final entry in inRange)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.standard),
              child: MoodEntryTile(
                entry: entry,
                onDelete: () => onDelete(entry),
              ),
            ),
        ],
      ],
    );
  }
}

class _NothingInThisPeriod extends StatelessWidget {
  const _NothingInThisPeriod();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Text(
        'No check-ins in this period. That’s completely okay.',
        textAlign: TextAlign.center,
        style: context.text.bodyMedium?.copyWith(
          color: context.colors.textSecondary,
        ),
      ),
    );
  }
}
