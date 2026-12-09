import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/safety_circle_contacts_table.dart';

import 'package:bloom/features/tools/safety_circle/data/models/safety_circle_slot.dart';
import 'package:drift/drift.dart';

part 'safety_circle_dao.g.dart';

@DriftAccessor(tables: [SafetyCircleContactsTable])
class SafetyCircleDao extends DatabaseAccessor<AppDatabase>
    with _$SafetyCircleDaoMixin {
  SafetyCircleDao(super.db);

  Future<SafetyCircleContactsTableData?> getById(String id) {
    return (select(
      safetyCircleContactsTable,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<SafetyCircleContactsTableData?> getBySlot(SafetyCircleSlot slot) {
    return (select(
      safetyCircleContactsTable,
    )..where((tbl) => tbl.slot.equalsValue(slot))).getSingleOrNull();
  }

  Future<List<SafetyCircleContactsTableData>> getAll({
    bool includeHidden = true,
  }) {
    final query = select(safetyCircleContactsTable);
    if (!includeHidden) {
      query.where((tbl) => tbl.isHidden.equals(false));
    }
    // Not ordered here: slot is stored as text, so SQL would sort it
    // alphabetically. The data source sorts by SafetyCircleSlot.index.
    return query.get();
  }

  Stream<List<SafetyCircleContactsTableData>> watchAll({
    bool includeHidden = true,
  }) {
    final query = select(safetyCircleContactsTable);
    if (!includeHidden) {
      query.where((tbl) => tbl.isHidden.equals(false));
    }
    // Ordered by the data source, see getAll.
    return query.watch();
  }

  /// Inserts a new slot or replaces the existing entry for that slot.
  ///
  /// The conflict target must be the slot column. Drift defaults to the
  /// primary key (id), and a new id for an occupied slot would then hit the
  /// unique slot index and throw instead of replacing the entry.
  Future<void> upsert(SafetyCircleContactsTableCompanion contact) {
    return into(safetyCircleContactsTable).insert(
      contact,
      onConflict: DoUpdate(
        (_) => contact,
        target: [safetyCircleContactsTable.slot],
      ),
    );
  }

  Future<bool> updateContact({
    required String id,
    required SafetyCircleContactsTableCompanion contact,
  }) async {
    final rows =
        await (update(
          safetyCircleContactsTable,
        )..where((tbl) => tbl.id.equals(id))).write(
          contact.copyWith(
            id: const Value.absent(),
            slot: const Value.absent(),
            createdAt: const Value.absent(),
          ),
        );
    return rows > 0;
  }

  Future<bool> setHidden({required String id, required bool isHidden}) async {
    final rows =
        await (update(
          safetyCircleContactsTable,
        )..where((tbl) => tbl.id.equals(id))).write(
          SafetyCircleContactsTableCompanion(
            isHidden: Value(isHidden),
            updatedAt: Value(DateTime.now()),
          ),
        );
    return rows > 0;
  }

  Future<bool> deleteById(String id) async {
    final rows = await (delete(
      safetyCircleContactsTable,
    )..where((tbl) => tbl.id.equals(id))).go();
    return rows > 0;
  }

  Future<bool> deleteBySlot(SafetyCircleSlot slot) async {
    final rows = await (delete(
      safetyCircleContactsTable,
    )..where((tbl) => tbl.slot.equalsValue(slot))).go();
    return rows > 0;
  }
}
