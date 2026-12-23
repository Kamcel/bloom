import 'dart:async';

import 'package:bloom/core/errors/bloom_error_message.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_state.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_repository.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'pregnancy_controller.g.dart';

@riverpod
class PregnancyController extends _$PregnancyController {
  StreamSubscription<PregnancyRecord?>? _pregnancySubscription;

  @override
  PregnancyState build() {
    ref.onDispose(() {
      _pregnancySubscription?.cancel();
    });

    // Reloads when the signed-in account changes.
    ref.watch(pregnancyRepositoryProvider);

    unawaited(Future<void>.microtask(loadPregnancy));

    return const PregnancyState.initial();
  }

  Future<void> loadPregnancy() async {
    state = const PregnancyState.loading();

    try {
      final repository = ref.read(pregnancyRepositoryProvider);

      var record = await repository.getPregnancy();
      record ??= await repository.initializeFromOnboarding();

      if (record == null) {
        state = const PregnancyState.empty();
        return;
      }

      state = PregnancyState.success(record: record);
      await _watchPregnancy(repository);
    } catch (error, stackTrace) {
      BloomErrorMessage.log(error, stackTrace, context: 'Load pregnancy');
      state = PregnancyState.error(
        message: BloomErrorMessage.from(
          error,
          fallback: BloomErrorMessage.loadFailed,
        ),
      );
    }
  }

  Future<void> _watchPregnancy(PregnancyRepository repository) async {
    await _pregnancySubscription?.cancel();

    _pregnancySubscription = repository.watchPregnancy().listen(
      (record) {
        if (record == null) {
          state = const PregnancyState.empty();
        } else {
          state = PregnancyState.success(record: record);
        }
      },
      onError: (Object error, StackTrace stackTrace) {
        BloomErrorMessage.log(
          error,
          stackTrace,
          context: 'Pregnancy data stream',
        );
        state = PregnancyState.error(
          message: BloomErrorMessage.from(
            error,
            fallback: BloomErrorMessage.loadFailed,
          ),
        );
      },
    );
  }

  Future<void> updatePregnancy(PregnancyRecord record) async {
    state = const PregnancyState.loading();

    try {
      final repository = ref.read(pregnancyRepositoryProvider);

      await repository.updatePregnancy(record);
      state = PregnancyState.success(record: record);
    } catch (error, stackTrace) {
      BloomErrorMessage.log(error, stackTrace, context: 'Update pregnancy');
      state = PregnancyState.error(
        message: BloomErrorMessage.from(
          error,
          fallback: BloomErrorMessage.saveFailed,
        ),
      );
    }
  }

  Future<void> refreshPregnancy() async {
    await loadPregnancy();
  }
}
