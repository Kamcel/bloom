
import 'package:bloom/features/support/features/calm_space/data/models/calm_practice.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'calm_session.freezed.dart';

@freezed
abstract class CalmSession with _$CalmSession {
  const CalmSession._();

  const factory CalmSession({
    required String id,
    required CalmPracticeId practiceId,
    required DateTime startedAt,
    required DateTime completedAt,
  }) = _CalmSession;

  Duration get actualDuration => completedAt.difference(startedAt);
}
