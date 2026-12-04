
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';

abstract interface class MoodRepository {
  /// Creates a new entry or updates the existing entry for that date.
  Future<MoodEntry> saveEntry(MoodEntry entry);

  Future<MoodEntry?> getEntryById(String id);

  Future<MoodEntry?> getEntryByDate(String date);

  Future<List<MoodEntry>> getAllEntries();

  Stream<List<MoodEntry>> watchAllEntries();

  Future<bool> deleteEntry(String id);
}
