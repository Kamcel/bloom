
import 'dart:async';

import 'package:bloom/features/support/features/contraction_tracker/data/models/contraction.dart';
import 'package:bloom/features/support/features/contraction_tracker/data/models/contraction_session.dart';
import 'package:bloom/features/support/features/contraction_tracker/presentation/provider/contraction_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'contraction_controller.g.dart';

@riverpod
class ContractionController extends _$ContractionController {
  @override
  FutureOr<void> build() {}

  // --------------------------------------------------
  // SESSION OPERATIONS
  // --------------------------------------------------

  /// Starts a new contraction tracking session.
  Future<void> startSession(ContractionSession session) {
    return _execute(() async {
      final repository = ref.read(contractionRepositoryProvider);

      await repository.startSession(session);

      _invalidateActiveSession();
    });
  }

  /// Completes the current tracking session.
  Future<void> completeSession({
    required String sessionId,
    required DateTime endedAt,
  }) {
    return _execute(() async {
      final repository = ref.read(contractionRepositoryProvider);

      await repository.completeSession(
        sessionId: sessionId,
        endedAt: endedAt,
      );

      _invalidateActiveSession();
      _invalidateHistory();
      _invalidateSession(sessionId);
    });
  }

  /// Deletes an entire contraction session.
  Future<bool> deleteSession(String id) async {
    return _execute(() async {
      final repository = ref.read(contractionRepositoryProvider);

      final deleted = await repository.deleteSession(id);

      _invalidateActiveSession();
      _invalidateHistory();
      _invalidateSession(id);

      return deleted;
    });
  }

  // --------------------------------------------------
  // CONTRACTION OPERATIONS
  // --------------------------------------------------

  /// Starts an individual contraction.
  Future<void> startContraction(Contraction contraction) {
    return _execute(() async {
      final repository = ref.read(contractionRepositoryProvider);

      await repository.startContraction(contraction);

      _invalidateActiveSession();
      _invalidateSession(contraction.sessionId);
    });
  }

  /// Ends an active contraction.
  Future<void> endContraction({
    required String sessionId,
    required String contractionId,
    required DateTime endedAt,
  }) {
    return _execute(() async {
      final repository = ref.read(contractionRepositoryProvider);

      await repository.endContraction(
        sessionId: sessionId,
        contractionId: contractionId,
        endedAt: endedAt,
      );

      _invalidateActiveSession();
      _invalidateSession(sessionId);
    });
  }

  /// Updates contraction details, including intensity and notes.
  Future<void> updateContraction(Contraction contraction) {
    return _execute(() async {
      final repository = ref.read(contractionRepositoryProvider);

      await repository.updateContraction(contraction);

      _invalidateActiveSession();
      _invalidateHistory();
      _invalidateSession(contraction.sessionId);
    });
  }

  /// Deletes an individual contraction.
  Future<bool> deleteContraction({
    required String sessionId,
    required String contractionId,
  }) async {
    return _execute(() async {
      final repository = ref.read(contractionRepositoryProvider);

      final deleted = await repository.deleteContraction(
        sessionId: sessionId,
        contractionId: contractionId,
      );

      _invalidateActiveSession();
      _invalidateHistory();
      _invalidateSession(sessionId);

      return deleted;
    });
  }

  // --------------------------------------------------
  // PRIVATE HELPERS
  // --------------------------------------------------

  /// Executes an operation and exposes its loading/error state.
  Future<T> _execute<T>(Future<T> Function() operation) async {
    state = const AsyncLoading();

    try {
      final result = await operation();

      state = const AsyncData(null);

      return result;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  void _invalidateActiveSession() {
    ref.invalidate(activeContractionSessionProvider);
  }

  void _invalidateHistory() {
    ref.invalidate(contractionSessionHistoryProvider);
  }

  void _invalidateSession(String id) {
    ref.invalidate(contractionSessionByIdProvider(id));
  }
}
