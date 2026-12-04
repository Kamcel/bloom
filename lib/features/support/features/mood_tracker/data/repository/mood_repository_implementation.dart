
import 'package:bloom/features/support/features/mood_tracker/data/local/mood_local_data_source.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';

import 'mood_repository.dart';

class MoodRepositoryImpl implements MoodRepository {
  MoodRepositoryImpl(this._localDataSource);

  final MoodLocalDataSource _localDataSource;

  @override
  Future<MoodEntry> saveEntry(MoodEntry entry) async {
    final existingEntry = await _localDataSource.getEntryByDate(
      entry.date,
    );

    if (existingEntry != null) {
      final updatedEntry = entry.copyWith(
        id: existingEntry.id,
        createdAt: existingEntry.createdAt,
      );

      final wasUpdated = await _localDataSource.updateEntry(
        updatedEntry,
      );

      if (!wasUpdated) {
        throw StateError('Unable to update mood entry.');
      }

      return updatedEntry;
    }

    await _localDataSource.insertEntry(entry);

    return entry;
  }

  @override
  Future<MoodEntry?> getEntryById(String id) {
    return _localDataSource.getEntryById(id);
  }

  @override
  Future<MoodEntry?> getEntryByDate(String date) {
    return _localDataSource.getEntryByDate(date);
  }

  @override
  Future<List<MoodEntry>> getAllEntries() {
    return _localDataSource.getAllEntries();
  }

  @override
  Stream<List<MoodEntry>> watchAllEntries() {
    return _localDataSource.watchAllEntries();
  }

  @override
  Future<bool> deleteEntry(String id) {
    return _localDataSource.deleteEntry(id);
  }
}
