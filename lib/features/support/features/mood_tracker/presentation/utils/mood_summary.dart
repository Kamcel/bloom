import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';

/// Plain counts for the stat tiles. It describes what happened and never
/// scores, ranks or judges it. There are no streaks on purpose.
class MoodSummary {
  const MoodSummary({
    required this.checkIns,
    required this.notesWritten,
    this.mostFrequent,
    this.latest,
  });

  /// [entries] must be newest first.
  factory MoodSummary.from(List<MoodEntry> entries) {
    final counts = <MoodType, int>{};
    var notes = 0;

    for (final e in entries) {
      counts[e.mood] = (counts[e.mood] ?? 0) + 1;
      if ((e.note ?? '').trim().isNotEmpty) notes++;
    }

    MoodType? top;
    var best = 0;
    for (final mood in MoodType.values) {
      final c = counts[mood] ?? 0;
      if (c > best) {
        best = c;
        top = mood;
      }
    }

    return MoodSummary(
      checkIns: entries.length,
      notesWritten: notes,
      mostFrequent: top,
      latest: entries.isEmpty ? null : entries.first.mood,
    );
  }

  final int checkIns;
  final int notesWritten;
  final MoodType? mostFrequent;
  final MoodType? latest;
}
