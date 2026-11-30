import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/pregnancy_table.dart';
import 'package:drift/drift.dart';

part 'pregnancy_dao.g.dart';

@DriftAccessor(tables: [PregnancyTable])
class PregnancyDao extends DatabaseAccessor<AppDatabase>
    with _$PregnancyDaoMixin {
  PregnancyDao(super.db);

  static const int _defaultRowId = 1;

  Future<PregnancyTableData?> getPregnancy() {
    return (select(
      pregnancyTable,
    )..where((tbl) => tbl.id.equals(_defaultRowId))).getSingleOrNull();
  }

  Stream<PregnancyTableData?> watchPregnancy() {
    return (select(
      pregnancyTable,
    )..where((tbl) => tbl.id.equals(_defaultRowId))).watchSingleOrNull();
  }

  /// Inserts only if no pregnancy record exists. Never overwrites.
  /// Returns true if a row was written.
  Future<bool> insertIfAbsent(PregnancyTableCompanion entry) {
    return transaction(() async {
      if (await getPregnancy() != null) return false;
      await into(pregnancyTable)
          .insert(entry.copyWith(id: const Value(_defaultRowId)));
      return true;
    });
  }

  /// Writes the given values to the existing row. Returns false if there is
  /// no row yet. Pass Value(null) to clear a field, Value.absent() to keep it.
  Future<bool> updatePregnancy(PregnancyTableCompanion entry) async {
    final rows =
        await (update(pregnancyTable)
              ..where((tbl) => tbl.id.equals(_defaultRowId)))
            .write(entry.copyWith(id: const Value.absent()));
    return rows > 0;
  }
}
