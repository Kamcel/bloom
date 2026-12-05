import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_range.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_color_legend.dart';

import 'package:contribution_heatmap/contribution_heatmap.dart';
import 'package:flutter/material.dart';

/// "Mood at a glance" for the Week view: a GitHub-style grid of the last
/// 20 weeks, one square per day, coloured by that day's mood.
///
/// The heatmap package colours by an integer, so each mood becomes
/// index + 1 (good = 1 ... sad = 6) and 0 means "no check-in". That number is
/// only a colour lookup. It is never shown and doesn't rank the moods.
class MoodContributionGrid extends StatelessWidget {
  const MoodContributionGrid({
    super.key,
    required this.range,
    required this.byDate,
    required this.onDayTap,
  });

  static const int weeksShown = 20;

  /// The week being viewed. The grid ends on its last day.
  final MoodDateRange range;

  /// ALL entries keyed by 'YYYY-MM-DD'. The grid spans more than one week.
  final Map<String, MoodEntry> byDate;

  final ValueChanged<MoodEntry> onDayTap;

  @override
  Widget build(BuildContext context) {
    final end = range.end;
    final start = DateTime(end.year, end.month, end.day - (weeksShown * 7 - 1));

    final entries = <ContributionEntry>[
      for (final e in byDate.values)
        if (!moodEntryDay(e).isBefore(start) && !moodEntryDay(e).isAfter(end))
          ContributionEntry(moodEntryDay(e), e.mood.index + 1),
    ];

    final empty = context.colors.textSecondary.withValues(alpha: 0.14);
    final scale = [empty, for (final m in MoodType.values) m.color(context)];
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
          Text('Mood at a glance', style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.standard),
          // reverse: true opens the scroll on the latest weeks.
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
                  value >= 1 && value <= scale.length - 1
                  ? scale[value]
                  : empty,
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
