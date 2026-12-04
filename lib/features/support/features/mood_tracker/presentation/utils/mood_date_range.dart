import 'package:intl/intl.dart';

enum MoodRangeKind { week, month }

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
DateTime _addDays(DateTime d, int n) => DateTime(d.year, d.month, d.day + n);

/// The period shown on the history screen. Dates are calendar days
/// (local midnight) and both ends are inclusive.
///   week  = 7 days ending on the anchor day (today by default)
///   month = the calendar month
class MoodDateRange {
  const MoodDateRange._(this.kind, this.start, this.end);

  factory MoodDateRange.current(MoodRangeKind kind, {DateTime? now}) {
    final today = _day(now ?? DateTime.now());

    return switch (kind) {
      MoodRangeKind.week => MoodDateRange._(kind, _addDays(today, -6), today),
      MoodRangeKind.month => MoodDateRange._(
        kind,
        DateTime(today.year, today.month, 1),
        DateTime(today.year, today.month + 1, 0),
      ),
    };
  }

  final MoodRangeKind kind;
  final DateTime start;
  final DateTime end;

  MoodDateRange previous() => switch (kind) {
    MoodRangeKind.week => MoodDateRange._(
      kind,
      _addDays(start, -7),
      _addDays(end, -7),
    ),
    MoodRangeKind.month => MoodDateRange._(
      kind,
      DateTime(start.year, start.month - 1, 1),
      DateTime(start.year, start.month, 0),
    ),
  };

  MoodDateRange next() => switch (kind) {
    MoodRangeKind.week => MoodDateRange._(
      kind,
      _addDays(start, 7),
      _addDays(end, 7),
    ),
    MoodRangeKind.month => MoodDateRange._(
      kind,
      DateTime(start.year, start.month + 1, 1),
      DateTime(start.year, start.month + 2, 0),
    ),
  };

  /// You can't go past the period that contains today.
  bool canGoNext({DateTime? now}) => end.isBefore(_day(now ?? DateTime.now()));

  bool contains(DateTime date) {
    final d = _day(date);
    return !d.isBefore(start) && !d.isAfter(end);
  }

  /// Counted in UTC so daylight saving can't shift the total by a day.
  int get dayCount =>
      DateTime.utc(
        end.year,
        end.month,
        end.day,
      ).difference(DateTime.utc(start.year, start.month, start.day)).inDays +
      1;

  List<DateTime> get days => [
    for (var i = 0; i < dayCount; i++) _addDays(start, i),
  ];

  String get label => switch (kind) {
    MoodRangeKind.week =>
      '${DateFormat('MMM d').format(start)} – ${DateFormat('MMM d').format(end)}',
    MoodRangeKind.month => DateFormat('MMMM yyyy').format(start),
  };
}
