import 'package:bloom/core/database/app_database.dart';
import 'package:bloom/core/database/data/daos/tools/baby_movement_dao.dart';
import 'package:bloom/core/database/data/daos/tools/movement_session_dao.dart';

import 'package:drift/drift.dart';

import '../models/baby_movement.dart';
import '../models/movement_session.dart';

abstract interface class BabyMovementLocalDataSource {
  Future<void> createSession(MovementSession session);

  Future<MovementSession?> getSessionById(String id);

  Future<MovementSession?> getActiveSession();

  Future<List<MovementSession>> getSessionHistory();

  Stream<List<MovementSession>> watchSessionHistory();

  Stream<MovementSession?> watchActiveSession();

  Stream<MovementSession?> watchSessionById(String id);

  Future<void> updateSession(MovementSession session);

  Future<bool> deleteSession(String id);

  Future<void> addMovement(BabyMovement movement);

  Future<void> updateMovement(BabyMovement movement);

  Future<bool> deleteMovement(String id);

  Future<List<BabyMovement>> getMovementsBySession(String sessionId);

  Stream<List<BabyMovement>> watchMovementsBySession(String sessionId);
}

class BabyMovementLocalDataSourceImpl implements BabyMovementLocalDataSource {
  BabyMovementLocalDataSourceImpl({
    required MovementSessionDao sessionDao,
    required BabyMovementDao movementDao,
  }) : _sessionDao = sessionDao,
       _movementDao = movementDao;

  final MovementSessionDao _sessionDao;
  final BabyMovementDao _movementDao;

  @override
  Future<void> createSession(MovementSession session) {
    return _sessionDao.insertSession(
      MovementSessionsTableCompanion.insert(
        id: session.id,
        startedAt: session.startedAt,
        status: session.status,
        notes: Value(session.notes),
        endedAt: Value(session.endedAt),
        createdAt: session.createdAt,
        updatedAt: session.updatedAt,
      ),
    );
  }

  @override
  Future<MovementSession?> getSessionById(String id) async {
    final result = await _sessionDao.getSessionById(id);

    if (result == null) return null;

    return _toSessionModel(result);
  }

  @override
  Future<MovementSession?> getActiveSession() async {
    final result = await _sessionDao.getActiveSession();

    if (result == null) return null;

    return _toSessionModel(result);
  }

  @override
  Future<List<MovementSession>> getSessionHistory() async {
    final results = await _sessionDao.getAllSessions();

    final completedSessions = results.where(
      (session) => session.status.name == 'completed',
    );

    return Future.wait(completedSessions.map(_toSessionModel));
  }

  @override
  Stream<List<MovementSession>> watchSessionHistory() {
    return _sessionDao.watchAllSessions().asyncMap((sessions) async {
      final completedSessions = sessions.where(
        (session) => session.status.name == 'completed',
      );

      return Future.wait(completedSessions.map(_toSessionModel));
    });
  }

  @override
  Stream<MovementSession?> watchActiveSession() {
    return _sessionDao.watchAllSessions().asyncMap((sessions) async {
      final activeSessions = sessions.where(
        (session) => session.status.name == 'active',
      );

      if (activeSessions.isEmpty) return null;

      return _toSessionModel(activeSessions.first);
    });
  }

  @override
  Stream<MovementSession?> watchSessionById(String id) {
    return _sessionDao.watchAllSessions().asyncMap((sessions) async {
      final matches = sessions.where((session) => session.id == id);

      if (matches.isEmpty) return null;

      return _toSessionModel(matches.first);
    });
  }

  @override
  Future<void> updateSession(MovementSession session) {
    return _sessionDao.updateSession(
      id: session.id,
      session: MovementSessionsTableCompanion(
        endedAt: Value(session.endedAt),
        status: Value(session.status),
        notes: Value(session.notes),
        updatedAt: Value(session.updatedAt),
      ),
    );
  }

  @override
  Future<bool> deleteSession(String id) {
    return _sessionDao.deleteSession(id);
  }

  @override
  Future<void> addMovement(BabyMovement movement) {
    return _movementDao.insertMovement(
      BabyMovementsTableCompanion.insert(
        id: movement.id,
        sessionId: movement.sessionId,
        recordedAt: movement.recordedAt,
        createdAt: movement.createdAt,
        updatedAt: movement.updatedAt,
      ),
    );
  }

  @override
  Future<void> updateMovement(BabyMovement movement) {
    return _movementDao.updateMovement(
      id: movement.id,
      movement: BabyMovementsTableCompanion(
        recordedAt: Value(movement.recordedAt),
        updatedAt: Value(movement.updatedAt),
      ),
    );
  }

  @override
  Future<bool> deleteMovement(String id) {
    return _movementDao.deleteMovement(id);
  }

  @override
  Future<List<BabyMovement>> getMovementsBySession(String sessionId) async {
    final results = await _movementDao.getMovementsBySession(sessionId);

    return results.map(_toMovementModel).toList();
  }

  @override
  Stream<List<BabyMovement>> watchMovementsBySession(String sessionId) {
    return _movementDao
        .watchMovementsBySession(sessionId)
        .map((movements) => movements.map(_toMovementModel).toList());
  }

  Future<MovementSession> _toSessionModel(
    MovementSessionsTableData data,
  ) async {
    final movements = await getMovementsBySession(data.id);

    return MovementSession(
      id: data.id,
      startedAt: data.startedAt,
      endedAt: data.endedAt,
      status: data.status,
      movements: movements,
      notes: data.notes,
      createdAt: data.createdAt,
      updatedAt: data.updatedAt,
    );
  }

  BabyMovement _toMovementModel(BabyMovementsTableData data) {
    return BabyMovement(
      id: data.id,
      sessionId: data.sessionId,
      recordedAt: data.recordedAt,
      createdAt: data.createdAt,
      updatedAt: data.updatedAt,
    );
  }
}
