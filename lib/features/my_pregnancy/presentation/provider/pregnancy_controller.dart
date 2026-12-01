
import 'dart:async';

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

    // Allow build() to return before the asynchronous loading begins.
    unawaited(Future<void>.microtask(loadPregnancy));

    return const PregnancyState.initial();
  }

  // ---------------------------------------------------------------------------
  // Load pregnancy
  // ---------------------------------------------------------------------------

  Future<void> loadPregnancy() async {
    state = const PregnancyState.loading();

    try {
      final repository = ref.read(pregnancyRepositoryProvider);

      // First, check for an existing pregnancy record.
      var record = await repository.getPregnancy();

      // If none exists, attempt to initialize from completed onboarding.
      record ??= await repository.initialzeFromOnboarding();

      if (record == null) {
        state = const PregnancyState.empty();
        return;
      }

      state = PregnancyState.success(record: record);

      // Listen for subsequent database changes.
      await _watchPregnancy(repository);
    } catch (error) {
      state = PregnancyState.error(message: error.toString());
    }
  }

  // ---------------------------------------------------------------------------
  // Watch pregnancy changes
  // ---------------------------------------------------------------------------

  Future<void> _watchPregnancy(
    PregnancyRepository repository,
  ) async {
    await _pregnancySubscription?.cancel();

    _pregnancySubscription = repository.watchPregnancy().listen(
      (record) {
        if (record == null) {
          state = const PregnancyState.empty();
        } else {
          state = PregnancyState.success(record: record);
        }
      },
      onError: (Object error) {
        state = PregnancyState.error(message: error.toString());
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Update pregnancy
  // ---------------------------------------------------------------------------

  Future<void> updatePregnancy(PregnancyRecord record) async {
    state = const PregnancyState.loading();

    try {
      final repository = ref.read(pregnancyRepositoryProvider);

      await repository.updatePregnancy(record);

      state = PregnancyState.success(record: record);
    } catch (error) {
      state = PregnancyState.error(message: error.toString());
    }
  }

  // ---------------------------------------------------------------------------
  // Refresh pregnancy
  // ---------------------------------------------------------------------------

  Future<void> refreshPregnancy() async {
    await loadPregnancy();
  }
}

