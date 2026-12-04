
import 'package:bloom/core/database/data/daos/support/mood_dao.dart';
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_entry.dart';
import 'package:bloom/features/support/features/mood_tracker/data/models/mood_type.dart';
import 'package:drift/drift.dart';

abstract interface class MoodLocalDataSource {
  Future<void> insertEntry(MoodEntry entry);

  Future<MoodEntry?> getEntryById(String id);

  Future<MoodEntry?> getEntryByDate(String date);

  Future<List<MoodEntry>> getAllEntries();

  Stream<List<MoodEntry>> watchAllEntries();

  Future<bool> updateEntry(MoodEntry entry);

  Future<bool> deleteEntry(String id);
}

class MoodLocalDataSourceImpl implements MoodLocalDataSource {
  MoodLocalDataSourceImpl(this._moodDao);

  final MoodDao _moodDao;

  @override
  Future<void> insertEntry(MoodEntry entry) {
    return _moodDao.insertEntry(_toCompanion(entry));
  }

  @override
  Future<MoodEntry?> getEntryById(String id) async {
    final result = await _moodDao.getEntryById(id);

    return result == null ? null : _toModel(result);
  }

  @override
  Future<MoodEntry?> getEntryByDate(String date) async {
    final result = await _moodDao.getEntryByDate(date);

    return result == null ? null : _toModel(result);
  }

  @override
  Future<List<MoodEntry>> getAllEntries() async {
    final results = await _moodDao.getAllEntries();

    return results.map(_toModel).toList();
  }

  @override
  Stream<List<MoodEntry>> watchAllEntries() {
    return _moodDao.watchAllEntries().map(
      (entries) => entries.map(_toModel).toList(),
    );
  }

  @override
  Future<bool> updateEntry(MoodEntry entry) {
    return _moodDao.updateEntry(
      id: entry.id,
      entry: _toCompanion(entry),
    );
  }

  @override
  Future<bool> deleteEntry(String id) {
    return _moodDao.deleteEntry(id);
  }

  MoodEntriesTableCompanion _toCompanion(MoodEntry entry) {
    return MoodEntriesTableCompanion.insert(
      id: entry.id,
      date: entry.date,
      createdAt: entry.createdAt,
      mood: entry.mood,
      note: Value(entry.note),
      offeredSupport: Value(entry.offeredSupport),
      supportResponse: Value(entry.supportResponse),
      journalEntryId: Value(entry.journalEntryId),
    );
  }

  MoodEntry _toModel(MoodEntriesTableData data) {
    return MoodEntry(
      id: data.id,
      date: data.date,
      createdAt: data.createdAt,
      mood: data.mood,
      note: data.note,
      offeredSupport: data.offeredSupport,
      supportResponse: data.supportResponse,
      journalEntryId: data.journalEntryId,
    );
  }
}
