import 'package:bloom/features/tools/contraction_tracker/data/models/contraction.dart';
import 'package:bloom/features/tools/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/tools/contraction_tracker/data/repository/contraction_repository_impl.dart';
import 'package:uuid/uuid.dart';

/// A fresh, active session. The repository refuses it if one already exists.
ContractionSession newSession({DateTime? now}) {
  return ContractionSession(
    id: const Uuid().v4(),
    startedAt: now ?? DateTime.now(),
  );
}

/// A contraction that has just started. Real timestamps are the source of
/// truth, so the timer stays right when the app is backgrounded or locked.
Contraction newContraction({required String sessionId, DateTime? now}) {
  final time = now ?? DateTime.now();

  return Contraction(
    id: const Uuid().v4(),
    sessionId: sessionId,
    startedAt: time,
    createdAt: time,
    updatedAt: time,
  );
}

/// The repository's own messages are already friendly ("End the current
/// contraction before starting another."), so show them as they are.
String contractionErrorMessage(Object error) {
  return error is ContractionTrackerException
      ? error.message
      : 'Something went wrong. Please try again.';
}
