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
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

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
    final l10n = AppLocalizations.of(context)!;

    final inRange =
        entries.where((entry) => range.contains(moodEntryDay(entry))).toList()
          ..sort((a, b) => b.date.compareTo(a.date));

    final byDate = {for (final entry in inRange) entry.date: entry};
    final allByDate = {for (final entry in entries) entry.date: entry};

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
          _NothingInThisPeriod(message: l10n.moodHistoryNoEntriesPeriod)
        else ...[
          MoodStatsGrid(summary: MoodSummary.from(inRange)),
          const SizedBox(height: AppSpacing.standard),
          MoodTimelineChart(range: range, byDate: byDate),
          const SizedBox(height: AppSpacing.group),
          Text(l10n.moodHistoryCheckIns, style: context.text.titleLarge),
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
  const _NothingInThisPeriod({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.group),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: context.text.bodyMedium?.copyWith(
          color: context.colors.textSecondary,
        ),
      ),
    );
  }
}
