
import 'package:drift/drift.dart';

import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/contraction_sessions_table.dart';

part 'contraction_session_dao.g.dart';

@DriftAccessor(tables: [ContractionSessionsTable])
class ContractionSessionDao extends DatabaseAccessor<AppDatabase>
    with _$ContractionSessionDaoMixin {
  ContractionSessionDao(super.db);

  Future<void> insertSession(
    ContractionSessionsTableCompanion session,
  ) {
    return into(contractionSessionsTable).insert(session);
  }

  Future<ContractionSessionsTableData?> getSessionById(
    String id,
  ) {
    return (select(contractionSessionsTable)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  Future<ContractionSessionsTableData?> getActiveSession() {
    return (select(contractionSessionsTable)
          ..where(
            (tbl) => tbl.status.equals(
              ContractionSessionStatus.active.name,
            ),
          )
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.startedAt),
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<List<ContractionSessionsTableData>> getAllSessions() {
    return (select(contractionSessionsTable)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.startedAt),
          ]))
        .get();
  }

  Stream<List<ContractionSessionsTableData>> watchAllSessions() {
    return (select(contractionSessionsTable)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.startedAt),
          ]))
        .watch();
  }

  Future<bool> updateSession({
    required String id,
    required ContractionSessionsTableCompanion session,
  }) async {
    final rows = await (update(contractionSessionsTable)
          ..where((tbl) => tbl.id.equals(id)))
        .write(session.copyWith(id: const Value.absent()));

    return rows > 0;
  }

  Future<bool> deleteSession(String id) async {
    final rows = await (delete(contractionSessionsTable)
          ..where((tbl) => tbl.id.equals(id)))
        .go();

    return rows > 0;
  }
}
