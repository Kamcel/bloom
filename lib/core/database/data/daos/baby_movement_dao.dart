import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/baby_movements_table.dart';
import 'package:drift/drift.dart';

part 'baby_movement_dao.g.dart';

@DriftAccessor(tables: [BabyMovementsTable])
class BabyMovementDao extends DatabaseAccessor<AppDatabase>
    with _$BabyMovementDaoMixin {
  BabyMovementDao(super.db);

  Future<void> insertMovement(BabyMovementsTableCompanion movement) {
    return into(babyMovementsTable).insert(movement);
  }

  Future<BabyMovementsTableData?> getMovementById(String id) {
    return (select(
      babyMovementsTable,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<List<BabyMovementsTableData>> getMovementsBySession(String sessionId) {
    return (select(babyMovementsTable)
          ..where((tbl) => tbl.sessionId.equals(sessionId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.recordedAt)]))
        .get();
  }

  Stream<List<BabyMovementsTableData>> watchMovementsBySession(
    String sessionId,
  ) {
    return (select(babyMovementsTable)
          ..where((tbl) => tbl.sessionId.equals(sessionId))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.recordedAt)]))
        .watch();
  }

  Future<bool> updateMovement({
    required String id,
    required BabyMovementsTableCompanion movement,
  }) async {
    final rows =
        await (update(
          babyMovementsTable,
        )..where((tbl) => tbl.id.equals(id))).write(
          movement.copyWith(
            id: const Value.absent(),
            sessionId: const Value.absent(),
            createdAt: const Value.absent(),
          ),
        );

    return rows > 0;
  }

  Future<bool> deleteMovement(String id) async {
    final rows = await (delete(
      babyMovementsTable,
    )..where((tbl) => tbl.id.equals(id))).go();

    return rows > 0;
  }
}
