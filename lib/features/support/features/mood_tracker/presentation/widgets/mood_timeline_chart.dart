import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_range.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// One row per mood, one column per day, a dot where you checked in.
/// The rows are the same order as the picker, not a ranking. Deliberately no
/// average line: it would turn feelings into a score.
class MoodTimelineChart extends StatelessWidget {
  const MoodTimelineChart({
    super.key,
    required this.range,
    required this.byDate,
  });

  static const double _rowHeight = 34;
  static const double _labelWidth = 34;

  final MoodDateRange range;
  final Map<String, MoodEntry> byDate;

  @override
  Widget build(BuildContext context) {
    final days = range.days;
    final dot = days.length <= 7 ? 12.0 : 7.0;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.standard),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your check-ins', style: context.text.titleMedium),
          const SizedBox(height: AppSpacing.standard),
          for (final mood in MoodType.values)
            SizedBox(
              height: _rowHeight,
              child: Row(
                children: [
                  SizedBox(
                    width: _labelWidth,
                    child: MoodImage(mood: mood, size: 26),
                  ),
                  for (final day in days)
                    Expanded(
                      child: Center(
                        child: byDate[moodDateKey(day)]?.mood == mood
                            ? Container(
                                width: dot,
                                height: dot,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: mood.color(context),
                                ),
                              )
                            : null,
                      ),
                    ),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.tight),
          Row(
            children: [
              const SizedBox(width: _labelWidth),
              for (final day in days)
                Expanded(
                  child: Center(
                    child: _showLabel(day, days.length)
                        ? Text(
                            days.length <= 7
                                ? DateFormat('E').format(day).substring(0, 1)
                                : '${day.day}',
                            style: context.text.labelSmall,
                          )
                        : null,
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.tight),
          Text(
            'This is a record of your check-ins, for your own reflection.',
            style: context.text.bodySmall?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  /// A week labels every day; a month labels the 1st, 8th, 15th, 22nd, 29th.
  bool _showLabel(DateTime day, int count) =>
      count <= 7 || (day.day - 1) % 7 == 0;
}
