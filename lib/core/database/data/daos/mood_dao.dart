
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/mood_entries_table.dart';
import 'package:drift/drift.dart';

part 'mood_dao.g.dart';

@DriftAccessor(tables: [MoodEntriesTable])
class MoodDao extends DatabaseAccessor<AppDatabase>
    with _$MoodDaoMixin {
  MoodDao(super.db);

  /// Retrieve a mother's mood entry for a specific date.
  Future<MoodEntriesTableData?> getEntryByDate(String date) {
    return (select(moodEntriesTable)
          ..where((tbl) => tbl.date.equals(date)))
        .getSingleOrNull();
  }

  /// Retrieve an entry by its ID.
  Future<MoodEntriesTableData?> getEntryById(String id) {
    return (select(moodEntriesTable)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  /// Retrieve all entries, newest date first.
  Future<List<MoodEntriesTableData>> getAllEntries() {
    return (select(moodEntriesTable)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.date)]))
        .get();
  }

  /// Observe mood history reactively.
  Stream<List<MoodEntriesTableData>> watchAllEntries() {
    return (select(moodEntriesTable)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.date)]))
        .watch();
  }

  /// Insert a new mood entry.
  Future<void> insertEntry(MoodEntriesTableCompanion entry) {
    return into(moodEntriesTable).insert(entry);
  }

  /// Update an existing entry without changing its original creation date.
  Future<bool> updateEntry({
    required String id,
    required MoodEntriesTableCompanion entry,
  }) async {
    final rows = await (update(moodEntriesTable)
          ..where((tbl) => tbl.id.equals(id)))
        .write(entry.copyWith(
          id: const Value.absent(),
          createdAt: const Value.absent(),
        ));

    return rows > 0;
  }

  /// Delete an entry.
  Future<bool> deleteEntry(String id) async {
    final rows = await (delete(moodEntriesTable)
          ..where((tbl) => tbl.id.equals(id)))
        .go();

    return rows > 0;
  }
}
