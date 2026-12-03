
import 'package:bloom/core/database/data/daos/support/journal_dao.dart';
import 'package:bloom/core/database/tables/support/journal_entries_table.dart';
import 'package:bloom/features/support/features/journal/data/models/journal_entry.dart';
import 'package:bloom/features/support/features/journal/data/models/journal_entry_type.dart';

abstract interface class JournalLocalDataSource {
  Future<void> insertEntry(JournalEntry entry);

  Future<JournalEntry?> getEntryById(String id);

  Future<List<JournalEntry>> getAllEntries();

  Stream<List<JournalEntry>> watchAllEntries();

  Future<bool> updateEntry(JournalEntry entry);

  Future<bool> deleteEntry(String id);
}

class JournalLocalDataSourceImpl implements JournalLocalDataSource {
  JournalLocalDataSourceImpl(this._journalDao);

  final JournalDao _journalDao;

  @override
  Future<void> insertEntry(JournalEntry entry) {
    return _journalDao.insertEntry(_toCompanion(entry));
  }

  @override
  Future<JournalEntry?> getEntryById(String id) async {
    final result = await _journalDao.getEntryById(id);

    return result == null ? null : _toModel(result);
  }

  @override
  Future<List<JournalEntry>> getAllEntries() async {
    final results = await _journalDao.getAllEntries();

    return results.map(_toModel).toList();
  }

  @override
  Stream<List<JournalEntry>> watchAllEntries() {
    return _journalDao.watchAllEntries().map(
      (entries) => entries.map(_toModel).toList(),
    );
  }

  @override
  Future<bool> updateEntry(JournalEntry entry) {
    return _journalDao.updateEntry(
      id: entry.id,
      entry: _toCompanion(entry),
    );
  }

  @override
  Future<bool> deleteEntry(String id) {
    return _journalDao.deleteEntry(id);
  }

  JournalEntriesTableCompanion _toCompanion(JournalEntry entry) {
    return JournalEntriesTableCompanion.insert(
      id: entry.id,
      entryType: entry.entryType.name,
      title: Value(entry.title),
      body: entry.body,
      createdAt: entry.createdAt,
      updatedAt: Value(entry.updatedAt),
      linkedEntityType: Value(entry.linkedEntityType?.name),
      linkedEntityId: Value(entry.linkedEntityId),
    );
  }

  JournalEntry _toModel(JournalEntriesTableData data) {
    return JournalEntry(
      id: data.id,
      entryType: JournalEntryType.values.byName(data.entryType),
      title: data.title,
      body: data.body,
      createdAt: data.createdAt,
      updatedAt: data.updatedAt,
      linkedEntityType: data.linkedEntityType == null
          ? null
          : JournalLinkedEntityType.values.byName(
              data.linkedEntityType!,
            ),
      linkedEntityId: data.linkedEntityId,
    );
  }
}
