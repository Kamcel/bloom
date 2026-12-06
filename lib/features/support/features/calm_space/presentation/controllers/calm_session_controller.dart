
import 'dart:async';

import 'package:bloom/features/support/features/calm_space/data/models/calm_session.dart';
import 'package:bloom/features/support/features/calm_space/presentation/provider/calm_space_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'calm_session_controller.g.dart';

@riverpod
class CalmSessionController extends _$CalmSessionController {
  @override
  FutureOr<void> build() {}

  /// Records a completed Calm Space practice session.
  Future<void> completeSession(CalmSession session) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repository = ref.read(calmSessionRepositoryProvider);

      await repository.saveCompletedSession(session);

      ref.invalidate(calmSessionHistoryProvider);
      ref.invalidate(
        calmSessionsByPracticeProvider(session.practiceId),
      );
    });
  }

  /// Deletes a completed session from local history.
  Future<bool> deleteSession(String id) async {
    var deleted = false;

    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repository = ref.read(calmSessionRepositoryProvider);

      deleted = await repository.deleteSession(id);

      if (deleted) {
        ref.invalidate(calmSessionHistoryProvider);
      }
    });

    return deleted;
  }
}
