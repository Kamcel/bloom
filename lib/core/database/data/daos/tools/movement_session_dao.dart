import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/movement_sessions_table.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/models/movement_session_status.dart';

import 'package:drift/drift.dart';

part 'movement_session_dao.g.dart';

@DriftAccessor(tables: [MovementSessionsTable])
class MovementSessionDao extends DatabaseAccessor<AppDatabase>
    with _$MovementSessionDaoMixin {
  MovementSessionDao(super.db);

  Future<void> insertSession(MovementSessionsTableCompanion session) {
    return into(movementSessionsTable).insert(session);
  }

  Future<MovementSessionsTableData?> getSessionById(String id) {
    return (select(
      movementSessionsTable,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
  }

  Future<MovementSessionsTableData?> getActiveSession() {
    return (select(movementSessionsTable)
          ..where((tbl) => tbl.status.equals(MovementSessionStatus.active.name))
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.startedAt)])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<List<MovementSessionsTableData>> getAllSessions() {
    return (select(
      movementSessionsTable,
    )..orderBy([(tbl) => OrderingTerm.desc(tbl.startedAt)])).get();
  }

  Stream<List<MovementSessionsTableData>> watchAllSessions() {
    return (select(
      movementSessionsTable,
    )..orderBy([(tbl) => OrderingTerm.desc(tbl.startedAt)])).watch();
  }

  Future<bool> updateSession({
    required String id,
    required MovementSessionsTableCompanion session,
  }) async {
    final rows =
        await (update(movementSessionsTable)..where((tbl) => tbl.id.equals(id)))
            .write(session.copyWith(id: const Value.absent()));

    return rows > 0;
  }

  Future<bool> deleteSession(String id) async {
    final rows = await (delete(
      movementSessionsTable,
    )..where((tbl) => tbl.id.equals(id))).go();

    return rows > 0;
  }
}
