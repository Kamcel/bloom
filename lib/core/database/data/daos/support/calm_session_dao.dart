
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/tables/calm_sessions_table.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:drift/drift.dart';

part 'calm_session_dao.g.dart';

@DriftAccessor(tables: [CalmSessionsTable])
class CalmSessionDao extends DatabaseAccessor<AppDatabase>
    with _$CalmSessionDaoMixin {
  CalmSessionDao(super.db);

  /// Insert a completed practice session.
  Future<void> insertSession(CalmSessionsTableCompanion session) {
    return into(calmSessionsTable).insert(session);
  }

  /// Retrieve a session by ID.
  Future<CalmSessionsTableData?> getSessionById(String id) {
    return (select(calmSessionsTable)
          ..where((tbl) => tbl.id.equals(id)))
        .getSingleOrNull();
  }

  /// Retrieve all sessions, newest first.
  Future<List<CalmSessionsTableData>> getAllSessions() {
    return (select(calmSessionsTable)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.completedAt),
          ]))
        .get();
  }

  /// Observe session history reactively.
  Stream<List<CalmSessionsTableData>> watchAllSessions() {
    return (select(calmSessionsTable)
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.completedAt),
          ]))
        .watch();
  }

  /// Retrieve sessions for a particular practice.
  Future<List<CalmSessionsTableData>> getSessionsByPractice(
    CalmPracticeId practiceId,
  ) {
    return (select(calmSessionsTable)
          ..where((tbl) => tbl.practiceId.equalsValue(practiceId))
          ..orderBy([
            (tbl) => OrderingTerm.desc(tbl.completedAt),
          ]))
        .get();
  }

  /// Delete a session by ID.
  Future<bool> deleteSession(String id) async {
    final rows = await (delete(calmSessionsTable)
          ..where((tbl) => tbl.id.equals(id)))
        .go();

    return rows > 0;
  }
}
