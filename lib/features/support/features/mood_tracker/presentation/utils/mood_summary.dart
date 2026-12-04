import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_view_provider.dart';

DateTime dayKey(DateTime d) => DateTime(d.year, d.month, d.day);

/// Groups check-ins by calendar day. Keeps the input order, so with newest
/// first, `.first` of each list is that day's latest check-in.
Map<DateTime, List<MoodRecord>> groupByDay(List<MoodRecord> records) {
  final map = <DateTime, List<MoodRecord>>{};
  for (final r in records) {
    map.putIfAbsent(dayKey(r.createdAt), () => []).add(r);
  }
  return map;
}

/// Plain counts for the stat tiles. It describes what happened and never
/// scores or judges it.
class MoodSummary {
  const MoodSummary({
    required this.checkIns,
    required this.daysCheckedIn,
    required this.notesWritten,
    this.mostFrequent,
  });

  factory MoodSummary.from(List<MoodRecord> records) {
    final days = <DateTime>{};
    final counts = <MoodKind, int>{};
    var notes = 0;

    for (final r in records) {
      days.add(dayKey(r.createdAt));
      counts[r.kind] = (counts[r.kind] ?? 0) + 1;
      if ((r.note ?? '').trim().isNotEmpty) notes++;
    }

    MoodKind? top;
    var best = 0;
    for (final kind in MoodKind.values) {
      final c = counts[kind] ?? 0;
      if (c > best) {
        best = c;
        top = kind;
      }
    }

    return MoodSummary(
      checkIns: records.length,
      daysCheckedIn: days.length,
      notesWritten: notes,
      mostFrequent: top,
    );
  }

  final int checkIns;
  final int daysCheckedIn;
  final int notesWritten;
  final MoodKind? mostFrequent;
}
