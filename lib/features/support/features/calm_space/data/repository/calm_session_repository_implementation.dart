
import 'package:bloom/features/support/features/calm_space/data/local/calm_session_local_data_source.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';
import 'package:bloom/features/support/features/calm_space/data/repository/calm_session_repository.dart';

class CalmSessionRepositoryImplementation
    implements CalmSessionRepository {
  const CalmSessionRepositoryImplementation({
    required CalmSessionLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  final CalmSessionLocalDataSource _localDataSource;

  @override
  Future<void> saveCompletedSession(CalmSession session) {
    if (session.id.trim().isEmpty) {
      throw ArgumentError('A session ID is required.');
    }

    if (!session.completedAt.isAfter(session.startedAt)) {
      throw ArgumentError(
        'A completed session must end after it starts.',
      );
    }

    return _localDataSource.insertSession(session);
  }

  @override
  Future<CalmSession?> getSessionById(String id) {
    return _localDataSource.getSessionById(id);
  }

  @override
  Future<List<CalmSession>> getSessionHistory() {
    return _localDataSource.getAllSessions();
  }

  @override
  Stream<List<CalmSession>> watchSessionHistory() {
    return _localDataSource.watchAllSessions();
  }

  @override
  Future<List<CalmSession>> getSessionsByPractice(
    CalmPracticeId practiceId,
  ) {
    return _localDataSource.getSessionsByPractice(practiceId);
  }

  @override
  Future<bool> deleteSession(String id) {
    return _localDataSource.deleteSession(id);
  }
}
