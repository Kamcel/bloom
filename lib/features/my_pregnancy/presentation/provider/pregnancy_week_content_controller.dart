import 'dart:async';

import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_content_state.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pregnancy_week_content_controller.g.dart';

@riverpod
class PregnancyWeekContentController extends _$PregnancyWeekContentController {
  @override
  PregnancyWeekContentState build() {
    // Subscribe to repository changes, including a change of app language.
    ref.watch(pregnancyWeekContentRepositoryProvider);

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
      BloomErrorMessage.log(
        error,
        stackTrace,
        context: 'Load pregnancy week content',
      );

      state = PregnancyWeekContentState.error(
        message: BloomErrorMessage.from(
          error,
          fallback: BloomErrorMessage.loadFailed,
        ),
      );
    }
  }

  Future<void> refresh() => loadPregnancyWeeks();
}