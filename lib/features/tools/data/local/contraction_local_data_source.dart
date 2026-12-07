
import 'package:bloom/core/database/data/daos/support/contraction_dao.dart';
import 'package:bloom/core/database/data/daos/support/contraction_session_dao.dart';
import 'package:bloom/core/database/app_database.dart';
import 'package:drift/drift.dart';

import '../models/contraction.dart';
import '../models/contraction_session.dart';

abstract interface class ContractionLocalDataSource {
  Future<void> createSession(ContractionSession session);

  Future<ContractionSession?> getSessionById(String id);

  Future<ContractionSession?> getActiveSession();

  Future<List<ContractionSession>> getSessionHistory();

  Future<void> updateSession(ContractionSession session);

  Future<bool> deleteSession(String id);

  Future<void> addContraction(Contraction contraction);

  Future<void> updateContraction(Contraction contraction);

  Future<bool> deleteContraction(String id);
}

class ContractionLocalDataSourceImpl
    implements ContractionLocalDataSource {
  ContractionLocalDataSourceImpl({
    required ContractionSessionDao sessionDao,
    required ContractionDao contractionDao,
  }) : _sessionDao = sessionDao,
       _contractionDao = contractionDao;

  final ContractionSessionDao _sessionDao;
  final ContractionDao _contractionDao;

  @override
  Future<void> createSession(ContractionSession session) {
    return _sessionDao.insertSession(
      ContractionSessionsTableCompanion.insert(
        id: session.id,
        startedAt: session.startedAt,
        status: session.status,
        endedAt: Value(session.endedAt),
      ),
    );
  }

  @override
  Future<ContractionSession?> getSessionById(String id) async {
    final result = await _sessionDao.getSessionById(id);

    if (result == null) return null;

    return _toSessionModel(result);
  }

  @override
  Future<ContractionSession?> getActiveSession() async {
    final result = await _sessionDao.getActiveSession();

    if (result == null) return null;

    return _toSessionModel(result);
  }

  @override
  Future<List<ContractionSession>> getSessionHistory() async {
    final results = await _sessionDao.getAllSessions();

    return Future.wait(results.map(_toSessionModel));
  }

  @override
  Future<void> updateSession(ContractionSession session) {
    return _sessionDao.updateSession(
      id: session.id,
      session: ContractionSessionsTableCompanion(
        endedAt: Value(session.endedAt),
        status: Value(session.status),
      ),
    );
  }

  @override
  Future<bool> deleteSession(String id) {
    return _sessionDao.deleteSession(id);
  }

  @override
  Future<void> addContraction(Contraction contraction) {
    return _contractionDao.insertContraction(
      ContractionsTableCompanion.insert(
        id: contraction.id,
        sessionId: contraction.sessionId,
        startedAt: contraction.startedAt,
        endedAt: Value(contraction.endedAt),
        intensity: Value(contraction.intensity),
        note: Value(contraction.note),
        createdAt: contraction.createdAt,
        updatedAt: contraction.updatedAt,
      ),
    );
  }

  @override
  Future<void> updateContraction(Contraction contraction) {
    return _contractionDao.updateContraction(
      id: contraction.id,
      contraction: ContractionsTableCompanion(
        startedAt: Value(contraction.startedAt),
        endedAt: Value(contraction.endedAt),
        intensity: Value(contraction.intensity),
        note: Value(contraction.note),
        updatedAt: Value(contraction.updatedAt),
      ),
    );
  }

  @override
  Future<bool> deleteContraction(String id) {
    return _contractionDao.deleteContraction(id);
  }

  Future<ContractionSession> _toSessionModel(
    ContractionSessionsTableData data,
  ) async {
    final contractions =
        await _contractionDao.getContractionsBySession(data.id);

    return ContractionSession(
      id: data.id,
      startedAt: data.startedAt,
      endedAt: data.endedAt,
      status: data.status,
      contractions: contractions.map(_toContractionModel).toList(),
    );
  }

  Contraction _toContractionModel(
    ContractionsTableData data,
  ) {
    return Contraction(
      id: data.id,
      sessionId: data.sessionId,
      startedAt: data.startedAt,
      endedAt: data.endedAt,
      intensity: data.intensity,
      note: data.note,
      createdAt: data.createdAt,
      updatedAt: data.updatedAt,
    );
  }
}
