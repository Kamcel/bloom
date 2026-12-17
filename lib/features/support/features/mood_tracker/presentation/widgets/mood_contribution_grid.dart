import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_range.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_color_legend.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:contribution_heatmap/contribution_heatmap.dart';
import 'package:flutter/material.dart';

class MoodContributionGrid extends StatelessWidget {
  const MoodContributionGrid({
    super.key,
    required this.range,
    required this.byDate,
    required this.onDayTap,
  });

  static const int weeksShown = 20;

  final MoodDateRange range;
  final Map<String, MoodEntry> byDate;
  final ValueChanged<MoodEntry> onDayTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final end = range.end;
    final start = DateTime(end.year, end.month, end.day - (weeksShown * 7 - 1));

    final entries = <ContributionEntry>[
      for (final entry in byDate.values)
        if (!moodEntryDay(entry).isBefore(start) &&
            !moodEntryDay(entry).isAfter(end))
          ContributionEntry(moodEntryDay(entry), entry.mood.index + 1),
    ];

    final empty = context.colors.textSecondary.withValues(alpha: 0.14);
    final scale = [
      empty,
      for (final mood in MoodType.values) mood.color(context),
    ];
    final labelStyle = context.text.labelSmall;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.moodHistoryGlance, style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.standard),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: ContributionHeatmap(
              entries: entries,
              minDate: start,
              maxDate: end,
              startWeekday: DateTime.monday,
              cellSize: 16,
              cellSpacing: 4,
              cellRadius: 5,
              padding: EdgeInsets.zero,
              weekdayLabel: WeekdayLabel.githubLike,
              monthTextStyle: labelStyle,
              weekdayTextStyle: labelStyle,
              customColorScale: (value) =>
                  value >= 1 && value < scale.length ? scale[value] : empty,
              onCellTap: (date, value) {
                final entry = byDate[moodDateKey(date)];
                if (entry != null) onDayTap(entry);
              },
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          const MoodColorLegend(),
        ],
      ),
    );
  }
}
