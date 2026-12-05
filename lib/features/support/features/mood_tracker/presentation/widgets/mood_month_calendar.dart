import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/core/theme/app_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_range.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/widgets/mood_image.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

/// "Mood at a glance" for the Month view: a calendar that shows the mood
/// image on every day the user checked in. Our own range header does the
/// month switching, so the calendar's header and swipe gestures are off.
class MoodMonthCalendar extends StatelessWidget {
  const MoodMonthCalendar({
    super.key,
    required this.range,
    required this.byDate,
    required this.onDayTap,
  });

  final MoodDateRange range;

  /// Entries keyed by 'YYYY-MM-DD'.
  final Map<String, MoodEntry> byDate;

  final ValueChanged<MoodEntry> onDayTap;

  @override
  Widget build(BuildContext context) {
    final weekdayStyle = context.text.labelSmall;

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
          const SizedBox(height: AppSpacing.tight),
          TableCalendar<MoodEntry>(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2100, 12, 31),
            focusedDay: range.start,
            calendarFormat: CalendarFormat.month,
            availableCalendarFormats: const {CalendarFormat.month: 'Month'},
            headerVisible: false,
            availableGestures: AvailableGestures.none,
            startingDayOfWeek: StartingDayOfWeek.monday,
            rowHeight: 62,
            daysOfWeekHeight: 28,
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: weekdayStyle ?? const TextStyle(),
              weekendStyle: weekdayStyle ?? const TextStyle(),
            ),
            calendarStyle: const CalendarStyle(outsideDaysVisible: false),
            onDaySelected: (selected, focused) {
              final entry = byDate[moodDateKey(selected)];
              if (entry != null) onDayTap(entry);
            },
            calendarBuilders: CalendarBuilders<MoodEntry>(
              defaultBuilder: (context, day, focusedDay) => _CalendarDay(
                day: day,
                entry: byDate[moodDateKey(day)],
                isToday: false,
              ),
              todayBuilder: (context, day, focusedDay) => _CalendarDay(
                day: day,
                entry: byDate[moodDateKey(day)],
                isToday: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalendarDay extends StatelessWidget {
  const _CalendarDay({
    required this.day,
    required this.entry,
    required this.isToday,
  });

  final DateTime day;
  final MoodEntry? entry;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final mood = entry?.mood;

    return Semantics(
      label: mood == null
          ? '${day.day}, no check-in'
          : '${day.day}, ${mood.label}',
      excludeSemantics: true,
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: mood == null
              ? Colors.transparent
              : mood.color(context).withValues(alpha: 0.22),
          borderRadius: BorderRadius.circular(14),
          border: isToday
              ? Border.all(color: context.colors.primary, width: 1.5)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${day.day}', style: context.text.labelSmall),
            if (mood != null) ...[
              const SizedBox(height: 2),
              MoodImage(mood: mood, size: 30),
            ],
          ],
        ),
      ),
    );
  }
}
