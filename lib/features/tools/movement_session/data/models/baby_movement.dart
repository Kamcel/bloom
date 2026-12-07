import 'package:freezed_annotation/freezed_annotation.dart';

part 'baby_movement.freezed.dart';

@freezed
abstract class BabyMovement with _$BabyMovement {
  const factory BabyMovement({
    required String id,
    required String sessionId,
    required DateTime recordedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _BabyMovement;
}
