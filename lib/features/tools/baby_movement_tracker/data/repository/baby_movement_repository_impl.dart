import '../local/baby_movement_local_data_source.dart';
import '../models/baby_movement.dart';
import '../models/movement_session.dart';
import '../models/movement_session_status.dart';
import 'baby_movement_repository.dart';

class BabyMovementRepositoryImpl implements BabyMovementRepository {
  BabyMovementRepositoryImpl({
    required BabyMovementLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final BabyMovementLocalDataSource _localDataSource;

  @override
  Future<void> startSession(MovementSession session) async {
    if (!session.isActive) {
      throw const BabyMovementException(
        'A new session must have active status.',
      );
    }

    if (session.endedAt != null) {
      throw const BabyMovementException(
        'An active session cannot have an end time.',
      );
    }

    if (session.movements.isNotEmpty) {
      throw const BabyMovementException(
        'A new session cannot contain existing movements.',
      );
    }

    if (session.startedAt.isAfter(session.createdAt)) {
      throw const BabyMovementException(
        'Session start time cannot be after its creation time.',
      );
    }

    final existingSession = await _localDataSource.getActiveSession();

    if (existingSession != null) {
      throw const BabyMovementException(
        'An active movement session already exists.',
      );
    }

    await _localDataSource.createSession(session);
  }

  @override
  Future<MovementSession?> getSessionById(String id) {
    return _localDataSource.getSessionById(id);
  }

  @override
  Future<MovementSession?> getActiveSession() {
    return _localDataSource.getActiveSession();
  }

  @override
  Future<List<MovementSession>> getSessionHistory() {
    return _localDataSource.getSessionHistory();
  }

  @override
  Stream<List<MovementSession>> watchSessionHistory() {
    return _localDataSource.watchSessionHistory();
  }

  @override
  Stream<MovementSession?> watchActiveSession() {
    return _localDataSource.watchActiveSession();
  }

  @override
  Stream<MovementSession?> watchSessionById(String id) {
    return _localDataSource.watchSessionById(id);
  }

  @override
  Future<void> endSession({
    required String sessionId,
    required DateTime endedAt,
  }) async {
    final session = await _requireSession(sessionId);

    if (!session.isActive) {
      throw const BabyMovementException(
        'Only an active session can be completed.',
      );
    }

    if (endedAt.isBefore(session.startedAt)) {
      throw const BabyMovementException(
        'Session end time cannot precede its start time.',
      );
    }

    await _localDataSource.updateSession(
      session.copyWith(
        endedAt: endedAt,
        status: MovementSessionStatus.completed,
        updatedAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<void> updateSessionNotes({
    required String sessionId,
    required String? notes,
  }) async {
    final session = await _requireSession(sessionId);

    await _localDataSource.updateSession(
      session.copyWith(
        notes: _normalizeNotes(notes),
        updatedAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<void> recordMovement(BabyMovement movement) async {
    final session = await _requireSession(movement.sessionId);

    if (!session.isActive) {
      throw const BabyMovementException(
        'Movements can only be recorded in an active session.',
      );
    }

    if (movement.recordedAt.isBefore(session.startedAt)) {
      throw const BabyMovementException(
        'Movement cannot be recorded before the session starts.',
      );
    }

    if (movement.recordedAt.isAfter(DateTime.now())) {
      throw const BabyMovementException(
        'Movement timestamp cannot be in the future.',
      );
    }

    await _localDataSource.addMovement(movement);
  }

  @override
  Future<void> updateMovement(BabyMovement movement) async {
    final session = await _requireSession(movement.sessionId);

    final existingMovements = await _localDataSource.getMovementsBySession(
      movement.sessionId,
    );

    final existing = existingMovements.where((item) => item.id == movement.id);

    if (existing.isEmpty) {
      throw const BabyMovementException('Movement not found in this session.');
    }

    if (movement.recordedAt.isBefore(session.startedAt) ||
        (session.endedAt != null &&
            movement.recordedAt.isAfter(session.endedAt!))) {
      throw const BabyMovementException(
        'Movement timestamp must fall within the session.',
      );
    }

    await _localDataSource.updateMovement(
      movement.copyWith(
        createdAt: existing.first.createdAt,
        sessionId: session.id,
        updatedAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<bool> deleteMovement({
    required String sessionId,
    required String movementId,
  }) async {
    final session = await _requireSession(sessionId);

    final movements = await _localDataSource.getMovementsBySession(sessionId);

    final exists = movements.any((movement) => movement.id == movementId);

    if (!exists) return false;

    if (session.isActive || session.isCompleted) {
      return _localDataSource.deleteMovement(movementId);
    }

    return false;
  }

  @override
  Future<bool> deleteSession(String id) async {
    final session = await _localDataSource.getSessionById(id);

    if (session == null) return false;

    return _localDataSource.deleteSession(id);
  }

  Future<MovementSession> _requireSession(String id) async {
    final session = await _localDataSource.getSessionById(id);

    if (session == null) {
      throw const BabyMovementException('Movement session not found.');
    }

    return session;
  }

  String? _normalizeNotes(String? notes) {
    final normalized = notes?.trim();

    if (normalized == null || normalized.isEmpty) {
      return null;
    }

    return normalized;
  }
}

class BabyMovementException implements Exception {
  const BabyMovementException(this.message);

  final String message;

  @override
  String toString() => message;
}
