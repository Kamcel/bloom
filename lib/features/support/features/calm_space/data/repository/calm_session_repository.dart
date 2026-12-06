
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';

abstract interface class CalmSessionRepository {
  /// Saves a completed Calm Space session.
  Future<void> saveCompletedSession(CalmSession session);

  /// Retrieves a session by its ID.
  Future<CalmSession?> getSessionById(String id);

  /// Retrieves all completed sessions, newest first.
  Future<List<CalmSession>> getSessionHistory();

  /// Observes completed session history reactively.
  Stream<List<CalmSession>> watchSessionHistory();

  /// Retrieves sessions for a particular practice.
  Future<List<CalmSession>> getSessionsByPractice(
    CalmPracticeId practiceId,
  );

  /// Deletes a session from local history.
  Future<bool> deleteSession(String id);
}
