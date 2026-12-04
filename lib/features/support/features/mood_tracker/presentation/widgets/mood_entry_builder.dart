import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_date_utils.dart';
import 'package:bloom/features/support/features/mood_tracker/presentation/utils/mood_presentation.dart';
import 'package:uuid/uuid.dart';

/// Builds the entry to hand to MoodController.saveMood.
///
/// Your repository keeps ONE entry per day: saving on a day that already has
/// one updates it. So when [existing] is today's entry we start from it, which
/// keeps its id, createdAt and journalEntryId. Pass the entry from
/// moodEntryByDateProvider, not a guess, or the journal link would be erased.
MoodEntry buildCheckInEntry({
  required MoodEntry? existing,
  required MoodType mood,
  required String? note,
  DateTime? now,
}) {
  final time = now ?? DateTime.now();
  final trimmed = note?.trim();
  final storedNote = trimmed == null || trimmed.isEmpty ? null : trimmed;

  if (existing == null) {
    return MoodEntry(
      id: const Uuid().v4(),
      date: moodDateKey(time),
      createdAt: time,
      mood: mood,
      note: storedNote,
      offeredSupport: mood.offersSupport,
    );
  }

  // A different mood is a new moment, so the support offer starts again.
  final moodChanged = existing.mood != mood;

  return existing.copyWith(
    mood: mood,
    note: storedNote,
    offeredSupport: moodChanged ? mood.offersSupport : existing.offeredSupport,
    supportResponse: moodChanged
        ? MoodSupportResponse.none
        : existing.supportResponse,
  );
}
