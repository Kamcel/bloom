import 'dart:async';

import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_content_state.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pregnancy_week_content_controller.g.dart';

@riverpod
class PregnancyWeekContentController
    extends _$PregnancyWeekContentController {
  @override
  PregnancyWeekContentState build() {
    unawaited(Future<void>.microtask(loadPregnancyWeeks));

    return const PregnancyWeekContentState.initial();
  }

  Future<void> loadPregnancyWeeks() async {
    state = const PregnancyWeekContentState.loading();

    try {
      final repository = ref.read(pregnancyWeekContentRepositoryProvider);
      final weeks = await repository.getPregnancyWeeks();

      if (weeks.isEmpty) {
        state = const PregnancyWeekContentState.empty();
        return;
      }

      state = PregnancyWeekContentState.success(weeks: weeks);
    } catch (error, stackTrace) {
      // Keep the stack trace available for debugging.
      state = PregnancyWeekContentState.error(
        message: error.toString(),
      );
    }
  }

  Future<void> refresh() => loadPregnancyWeeks();
}