
import 'package:bloom/core/database/data/daos/calm_session_dao.dart';
import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';
import 'package:drift/drift.dart';

abstract interface class CalmSessionLocalDataSource {
  Future<void> insertSession(CalmSession session);

  Future<CalmSession?> getSessionById(String id);

  Future<List<CalmSession>> getAllSessions();

  Stream<List<CalmSession>> watchAllSessions();

  Future<List<CalmSession>> getSessionsByPractice(
    CalmPracticeId practiceId,
  );

  Future<bool> deleteSession(String id);
}

class CalmSessionLocalDataSourceImpl
    implements CalmSessionLocalDataSource {
  CalmSessionLocalDataSourceImpl(this._calmSessionDao);

  final CalmSessionDao _calmSessionDao;

  @override
  Future<void> insertSession(CalmSession session) {
    return _calmSessionDao.insertSession(_toCompanion(session));
  }

  @override
  Future<CalmSession?> getSessionById(String id) async {
    final result = await _calmSessionDao.getSessionById(id);

    return result == null ? null : _toModel(result);
  }

  @override
  Future<List<CalmSession>> getAllSessions() async {
    final results = await _calmSessionDao.getAllSessions();

    return results.map(_toModel).toList();
  }

  @override
  Stream<List<CalmSession>> watchAllSessions() {
    return _calmSessionDao.watchAllSessions().map(
      (sessions) => sessions.map(_toModel).toList(),
    );
  }

  @override
  Future<List<CalmSession>> getSessionsByPractice(
    CalmPracticeId practiceId,
  ) async {
    final results = await _calmSessionDao.getSessionsByPractice(
      practiceId,
    );

    return results.map(_toModel).toList();
  }

  @override
  Future<bool> deleteSession(String id) {
    return _calmSessionDao.deleteSession(id);
  }

  CalmSessionsTableCompanion _toCompanion(CalmSession session) {
    return CalmSessionsTableCompanion.insert(
      id: session.id,
      practiceId: session.practiceId,
      startedAt: session.startedAt,
      completedAt: session.completedAt,
    );
  }

  CalmSession _toModel(CalmSessionsTableData data) {
    return CalmSession(
      id: data.id,
      practiceId: data.practiceId,
      startedAt: data.startedAt,
      completedAt: data.completedAt,
    );
  }
}
