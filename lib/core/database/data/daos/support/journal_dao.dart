
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/support/journal_entries_table.dart';
import 'package:drift/drift.dart';

part 'journal_dao.g.dart';

@DriftAccessor(tables: [JournalEntriesTable])
class JournalDao extends DatabaseAccessor<AppDatabase>
    with _$JournalDaoMixin {
  JournalDao(super.db);

  // Create a journal entry.
  Future<void> insertEntry(JournalEntriesTableCompanion entry) {
    return into(journalEntriesTable).insert(entry);
  }

  // Retrieve one entry by ID.
  Future<JournalEntriesTableData?> getEntryById(String id) {
    return (select(journalEntriesTable)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  // Retrieve all entries, newest first.
  Future<List<JournalEntriesTableData>> getAllEntries() {
    return (select(journalEntriesTable)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.createdAt),
          ]))
        .get();
  }

  // Observe entries reactively.
  Stream<List<JournalEntriesTableData>> watchAllEntries() {
    return (select(journalEntriesTable)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.createdAt),
          ]))
        .watch();
  }

  // Update an existing entry.
  Future<bool> updateEntry({
    required String id,
    required JournalEntriesTableCompanion entry,
  }) async {
    final rows = await (update(journalEntriesTable)
          ..where((tbl) => tbl.id.equals(id)))
        .write(entry.copyWith(id: const Value.absent()));

    return rows > 0;
  }

  // Delete an entry.
  Future<bool> deleteEntry(String id) async {
    final rows = await (delete(journalEntriesTable)
          ..where((tbl) => tbl.id.equals(id)))
        .go();

    return rows > 0;
  }
}
