import 'package:freezed_annotation/freezed_annotation.dart';

import 'baby_movement.dart';
import 'movement_session_status.dart';

part 'movement_session.freezed.dart';

@freezed
abstract class MovementSession with _$MovementSession {
  const MovementSession._();

  const factory MovementSession({
    required String id,
    required DateTime startedAt,
    DateTime? endedAt,
    @Default(MovementSessionStatus.active) MovementSessionStatus status,
    @Default([]) List<BabyMovement> movements,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _MovementSession;

  int get movementCount => movements.length;

  Duration? get duration {
    final end = endedAt;
    if (end == null) return null;

    return end.difference(startedAt);
  }

  bool get isActive => status == MovementSessionStatus.active;

  bool get isCompleted => status == MovementSessionStatus.completed;
}
