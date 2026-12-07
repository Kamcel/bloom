
import '../local/contraction_local_data_source.dart';
import '../models/contraction.dart';
import '../models/contraction_session.dart';
import '../models/contraction_session_status.dart';
import 'contraction_repository.dart';

class ContractionRepositoryImpl implements ContractionRepository {
  ContractionRepositoryImpl({
    required ContractionLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final ContractionLocalDataSource _localDataSource;

  // --------------------------------------------------
  // SESSION OPERATIONS
  // --------------------------------------------------

  @override
  Future<void> startSession(ContractionSession session) async {
    if (!session.isActive || session.endedAt != null) {
      throw ContractionTrackerException(
        'A new session must have active status and no end time.',
      );
    }

    if (session.contractions.isNotEmpty) {
      throw ContractionTrackerException(
        'A new session cannot contain existing contractions.',
      );
    }

    final activeSession = await _localDataSource.getActiveSession();

    if (activeSession != null) {
      throw ContractionTrackerException(
        'An active contraction session already exists.',
      );
    }

    await _localDataSource.createSession(session);
  }

  @override
  Future<ContractionSession?> getSessionById(String id) {
    return _localDataSource.getSessionById(id);
  }

  @override
  Future<ContractionSession?> getActiveSession() {
    return _localDataSource.getActiveSession();
  }

  @override
  Future<List<ContractionSession>> getSessionHistory() async {
    final sessions = await _localDataSource.getSessionHistory();

    return sessions
        .where(
          (session) =>
              session.status == ContractionSessionStatus.completed,
        )
        .toList()
      ..sort((a, b) => b.startedAt.compareTo(a.startedAt));
  }

  @override
  Future<void> completeSession({
    required String sessionId,
    required DateTime endedAt,
  }) async {
    final session = await _requireSession(sessionId);

    if (!session.isActive) {
      throw ContractionTrackerException(
        'This session has already been completed.',
      );
    }

    if (endedAt.isBefore(session.startedAt)) {
      throw ContractionTrackerException(
        'Session end time cannot be before its start time.',
      );
    }

    final hasActiveContraction = session.contractions.any(
      (contraction) => !contraction.isCompleted,
    );

    if (hasActiveContraction) {
      throw ContractionTrackerException(
        'End the active contraction before completing the session.',
      );
    }

    await _localDataSource.updateSession(
      session.copyWith(
        endedAt: endedAt,
        status: ContractionSessionStatus.completed,
      ),
    );
  }

  @override
  Future<bool> deleteSession(String id) async {
    await _requireSession(id);
    return _localDataSource.deleteSession(id);
  }

  // --------------------------------------------------
  // CONTRACTION OPERATIONS
  // --------------------------------------------------

  @override
  Future<void> startContraction(Contraction contraction) async {
    final session = await _requireSession(contraction.sessionId);

    if (!session.isActive) {
      throw ContractionTrackerException(
        'Cannot add contractions to a completed session.',
      );
    }

    if (contraction.isCompleted) {
      throw ContractionTrackerException(
        'A new contraction cannot already have an end time.',
      );
    }

    if (contraction.startedAt.isBefore(session.startedAt)) {
      throw ContractionTrackerException(
        'Contraction cannot start before its session.',
      );
    }

    final hasActiveContraction = session.contractions.any(
      (item) => !item.isCompleted,
    );

    if (hasActiveContraction) {
      throw ContractionTrackerException(
        'End the current contraction before starting another.',
      );
    }

    await _localDataSource.addContraction(contraction);
  }

  @override
  Future<void> endContraction({
    required String sessionId,
    required String contractionId,
    required DateTime endedAt,
  }) async {
    final session = await _requireSession(sessionId);

    if (!session.isActive) {
      throw ContractionTrackerException(
        'Cannot modify an active contraction in a completed session.',
      );
    }

    final contraction = _findContraction(
      session,
      contractionId,
    );

    if (contraction.isCompleted) {
      throw ContractionTrackerException(
        'This contraction has already ended.',
      );
    }

    if (endedAt.isBefore(contraction.startedAt)) {
      throw ContractionTrackerException(
        'Contraction end time cannot be before its start time.',
      );
    }

    await _localDataSource.updateContraction(
      contraction.copyWith(
        endedAt: endedAt,
        updatedAt: DateTime.now(),
      ),
    );
  }

  @override
  Future<void> updateContraction(Contraction contraction) async {
    final session = await _requireSession(contraction.sessionId);

    final existing = _findContraction(
      session,
      contraction.id,
    );

    if (contraction.startedAt.isBefore(session.startedAt)) {
      throw ContractionTrackerException(
        'Contraction cannot start before its session.',
      );
    }

    final endedAt = contraction.endedAt;

    if (endedAt != null &&
        endedAt.isBefore(contraction.startedAt)) {
      throw ContractionTrackerException(
        'Contraction end time cannot be before its start time.',
      );
    }

    await _localDataSource.updateContraction(
      contraction.copyWith(
        id: existing.id,
        sessionId: existing.sessionId,
        createdAt: existing.createdAt,
      ),
    );
  }

  @override
  Future<bool> deleteContraction({
    required String sessionId,
    required String contractionId,
  }) async {
    final session = await _requireSession(sessionId);

    _findContraction(session, contractionId);

    return _localDataSource.deleteContraction(contractionId);
  }

  // --------------------------------------------------
  // PRIVATE HELPERS
  // --------------------------------------------------

  Future<ContractionSession> _requireSession(String id) async {
    final session = await _localDataSource.getSessionById(id);

    if (session == null) {
      throw ContractionTrackerException(
        'Contraction session not found.',
      );
    }

    return session;
  }

  Contraction _findContraction(
    ContractionSession session,
    String contractionId,
  ) {
    for (final contraction in session.contractions) {
      if (contraction.id == contractionId) {
        return contraction;
      }
    }

    throw ContractionTrackerException(
      'Contraction not found in this session.',
    );
  }
}

class ContractionTrackerException implements Exception {
  const ContractionTrackerException(this.message);

  final String message;

  @override
  String toString() => message;
}
