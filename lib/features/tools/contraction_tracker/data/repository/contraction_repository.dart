
import '../models/contraction.dart';
import '../models/contraction_session.dart';

abstract interface class ContractionRepository {
  Future<void> startSession(ContractionSession session);

  Future<ContractionSession?> getSessionById(String id);

  Future<ContractionSession?> getActiveSession();

  Future<List<ContractionSession>> getSessionHistory();

  Future<void> startContraction(Contraction contraction);

  Future<void> endContraction({
    required String sessionId,
    required String contractionId,
    required DateTime endedAt,
  });

  Future<void> updateContraction(Contraction contraction);

  Future<bool> deleteContraction({
    required String sessionId,
    required String contractionId,
  });

  Future<void> completeSession({
    required String sessionId,
    required DateTime endedAt,
  });

  Future<bool> deleteSession(String id);
}
