import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_range.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// "Mood at a glance": one soft tile per day, coloured by that day's mood.
/// A week shows faces; a month shows a calendar of colours.
class MoodGlanceCard extends StatelessWidget {
  const MoodGlanceCard({super.key, required this.range, required this.byDate});

  final MoodDateRange range;

  /// Entries keyed by their 'YYYY-MM-DD' date.
  final Map<String, MoodEntry> byDate;

  @override
  Widget build(BuildContext context) {
    final isWeek = range.kind == MoodRangeKind.week;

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
          isWeek
              ? _WeekRow(range: range, byDate: byDate)
              : _MonthGrid(range: range, byDate: byDate),
        ],
      ),
    );
  }
}

class _WeekRow extends StatelessWidget {
  const _WeekRow({required this.range, required this.byDate});

  final MoodDateRange range;
  final Map<String, MoodEntry> byDate;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final day in range.days)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Column(
                children: [
                  _DayCell(
                    day: day,
                    entry: byDate[moodDateKey(day)],
                    showImage: true,
                  ),
                  const SizedBox(height: AppSpacing.tight),
                  Text(
                    DateFormat('E').format(day).substring(0, 1),
                    style: context.text.labelSmall,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({required this.range, required this.byDate});

  static const _initials = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  final MoodDateRange range;
  final Map<String, MoodEntry> byDate;

  @override
  Widget build(BuildContext context) {
    final days = range.days;
    final leading = range.start.weekday - 1; // Monday first
    final cells = leading + days.length;
    final rows = (cells / 7).ceil();

    return Column(
      children: [
        Row(
          children: [
            for (final initial in _initials)
              Expanded(
                child: Center(
                  child: Text(initial, style: context.text.labelSmall),
                ),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.tight),
        for (var r = 0; r < rows; r++)
          Row(
            children: [
              for (var c = 0; c < 7; c++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: _cellAt(r * 7 + c, leading, days),
                  ),
                ),
            ],
          ),
      ],
    );
  }

  Widget _cellAt(int index, int leading, List<DateTime> days) {
    final dayIndex = index - leading;
    if (dayIndex < 0 || dayIndex >= days.length) {
      return const AspectRatio(aspectRatio: 1, child: SizedBox.shrink());
    }

    final day = days[dayIndex];
    return _DayCell(
      day: day,
      entry: byDate[moodDateKey(day)],
      showImage: false,
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.entry,
    required this.showImage,
  });

  final DateTime day;
  final MoodEntry? entry;
  final bool showImage;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isToday =
        day.year == now.year && day.month == now.month && day.day == now.day;
    final mood = entry?.mood;

    return Semantics(
      label: mood == null
          ? '${DateFormat('MMM d').format(day)}, no check-in'
          : '${DateFormat('MMM d').format(day)}, ${mood.label}',
      excludeSemantics: true,
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: mood == null
                ? context.colors.background
                : mood.color(context).withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(10),
            border: isToday
                ? Border.all(color: context.colors.primary, width: 1.5)
                : null,
          ),
          child: showImage && mood != null
              ? LayoutBuilder(
                  builder: (context, constraints) =>
                      MoodImage(mood: mood, size: constraints.maxWidth * 0.8),
                )
              : showImage
              ? null
              : Text('${day.day}', style: context.text.labelSmall),
        ),
      ),
    );
  }
}
