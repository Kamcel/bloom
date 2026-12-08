import 'dart:async';

import 'package:bloom/features/tools/baby_movement_tracker/data/models/baby_movement.dart';
import 'package:bloom/features/tools/baby_movement_tracker/data/models/movement_session.dart';

import 'package:bloom/features/tools/baby_movement_tracker/presentation/provider/baby_movement_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'baby_movement_controller.g.dart';

@Riverpod(keepAlive: true)
class BabyMovementController extends _$BabyMovementController {
  @override
  FutureOr<void> build() {}

  // --------------------------------------------------
  // SESSION OPERATIONS
  // --------------------------------------------------

  /// Starts a new movement tracking session.
  Future<void> startSession(MovementSession session) {
    return _execute(() async {
      final repository = ref.read(babyMovementRepositoryProvider);

      await repository.startSession(session);

      _invalidateActiveSession();
    });
  }

  /// Ends the active movement tracking session.
  Future<void> endSession({
    required String sessionId,
    required DateTime endedAt,
  }) {
    return _execute(() async {
      final repository = ref.read(babyMovementRepositoryProvider);

      await repository.endSession(sessionId: sessionId, endedAt: endedAt);

      _invalidateActiveSession();
      _invalidateHistory();
      _invalidateSession(sessionId);
    });
  }

  /// Updates optional session notes.
  Future<void> updateSessionNotes({
    required String sessionId,
    required String? notes,
  }) {
    return _execute(() async {
      final repository = ref.read(babyMovementRepositoryProvider);

      await repository.updateSessionNotes(sessionId: sessionId, notes: notes);

      _invalidateActiveSession();
      _invalidateHistory();
      _invalidateSession(sessionId);
    });
  }

  /// Deletes an entire movement session.
  Future<bool> deleteSession(String id) {
    return _execute(() async {
      final repository = ref.read(babyMovementRepositoryProvider);

      final deleted = await repository.deleteSession(id);

      _invalidateActiveSession();
      _invalidateHistory();
      _invalidateSession(id);

      return deleted;
    });
  }

  // --------------------------------------------------
  // MOVEMENT OPERATIONS
  // --------------------------------------------------

  /// Records a new baby movement.
  Future<void> recordMovement(BabyMovement movement) {
    return _execute(() async {
      final repository = ref.read(babyMovementRepositoryProvider);

      await repository.recordMovement(movement);

      _invalidateActiveSession();
      _invalidateSession(movement.sessionId);
    });
  }

  /// Updates a previously recorded movement.
  Future<void> updateMovement(BabyMovement movement) {
    return _execute(() async {
      final repository = ref.read(babyMovementRepositoryProvider);

      await repository.updateMovement(movement);

      _invalidateActiveSession();
      _invalidateHistory();
      _invalidateSession(movement.sessionId);
    });
  }

  /// Deletes an individual movement.
  Future<bool> deleteMovement({
    required String sessionId,
    required String movementId,
  }) {
    return _execute(() async {
      final repository = ref.read(babyMovementRepositoryProvider);

      final deleted = await repository.deleteMovement(
        sessionId: sessionId,
        movementId: movementId,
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
    ref.invalidate(activeBabyMovementSessionProvider);
  }

  void _invalidateHistory() {
    ref.invalidate(babyMovementSessionHistoryProvider);
  }

  void _invalidateSession(String id) {
    ref.invalidate(babyMovementSessionByIdProvider(id));
  }
}
