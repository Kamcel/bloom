import 'dart:async';

import '../models/baby_movement.dart';
import '../models/movement_session.dart';

abstract interface class BabyMovementRepository {
  Future<void> startSession(MovementSession session);

  Future<MovementSession?> getSessionById(String id);

  Future<MovementSession?> getActiveSession();

  Future<List<MovementSession>> getSessionHistory();

  Stream<List<MovementSession>> watchSessionHistory();

  Stream<MovementSession?> watchActiveSession();

  Stream<MovementSession?> watchSessionById(String id);

  Future<void> endSession({
    required String sessionId,
    required DateTime endedAt,
  });

  Future<void> updateSessionNotes({
    required String sessionId,
    required String? notes,
  });

  Future<void> recordMovement(BabyMovement movement);

  Future<void> updateMovement(BabyMovement movement);

  Future<bool> deleteMovement({
    required String sessionId,
    required String movementId,
  });

  Future<bool> deleteSession(String id);
}
