import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';

import 'package:bloom/features/support/features/mood_tracker/presentation/provider/mood_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

// ADAPT: this is the only file in the mood UI that knows your data layer.
// The names below are guesses that follow your Journal feature. Change the
// imports, the typedef and the three marked lines to match your real ones.

/// ADAPT: your mood enum (good, calm, okay, worried, anxious, sad).
typedef MoodKind = MoodType;

/// What the UI needs from one check-in. Nothing else leaks out of this file.
class MoodRecord {
  const MoodRecord({
    required this.id,
    required this.kind,
    required this.createdAt,
    this.note,
  });

  final String id;
  final MoodKind kind;
  final DateTime createdAt;
  final String? note;
}

/// Newest first.
final moodRecordsProvider = Provider<AsyncValue<List<MoodRecord>>>((ref) {
  // ADAPT: your entries provider (AsyncValue<List<MoodEntry>>).
  return ref.watch(moodEntriesProvider).whenData((entries) {
    final records = [
      for (final e in entries)
        MoodRecord(
          id: e.id,
          kind: e.mood, // ADAPT: field name
          note: e.note, // ADAPT: field name
          createdAt: e.createdAt,
        ),
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return records;
  });
});

/// Saves a check-in. Returns false if saving failed.
Future<bool> saveMoodCheckIn(
  WidgetRef ref, {
  required MoodKind kind,
  String? note,
}) async {
  final trimmed = note?.trim();

  // ADAPT: your controller + create method + entry constructor.
  await ref
      .read(moodControllerProvider.notifier)
      .createEntry(
        MoodEntry(
          id: const Uuid().v4(),
          mood: kind,
          note: trimmed == null || trimmed.isEmpty ? null : trimmed,
          createdAt: DateTime.now(),
          date: '',
        ),
      );

  return !ref.read(moodControllerProvider).hasError;
}

void refreshMoods(WidgetRef ref) => ref.invalidate(moodEntriesProvider);
