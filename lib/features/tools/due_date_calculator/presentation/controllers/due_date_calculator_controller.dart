import 'dart:async';

import 'package:bloom/core/models/dating_method.dart';
import 'package:bloom/core/models/dating_result.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_repository.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_provider.dart';
import 'package:bloom/features/tools/due_date_calculator/domain/services/due_date_calculator_service.dart';
import 'package:bloom/features/tools/due_date_calculator/presentation/providers/due_date_calculator_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'due_date_calculator_controller.g.dart';

/// Thrown when a save would replace a clinician-confirmed EDD without the
/// mother explicitly confirming that she intends to do so.
class ProviderConfirmedDateChangeRequiresConfirmation implements Exception {
  const ProviderConfirmedDateChangeRequiresConfirmation();

  @override
  String toString() =>
      'This due date was confirmed by a healthcare professional. Confirm before replacing it.';
}

@riverpod
class DueDateCalculatorController extends _$DueDateCalculatorController {
  @override
  FutureOr<void> build() {}

  /// Calculates a preview from the form's current record without saving it.
  DatingResult? calculatePreview(PregnancyRecord draft, {DateTime? now}) {
    final validation = DueDateCalculatorService.validate(draft, now: now);
    if (validation != null) return null;
    return DueDateCalculatorService.calculate(draft, now: now);
  }

  /// Saves an updated dating method and its inputs to the existing pregnancy
  /// record. Pass the form's complete PregnancyRecord draft.
  Future<void> saveDating(
    PregnancyRecord draft, {
    bool confirmReplacingProviderConfirmedDate = false,
    DateTime? now,
  }) async {
    state = const AsyncLoading();
    try {
      final repository = ref.read(pregnancyRepositoryProvider);
      final current = await repository.getPregnancy() ??
          await repository.initializeFromOnboarding();

      if (current == null) {
        throw StateError(
          'Pregnancy information is not available. Complete onboarding first.',
        );
      }

      final isReplacingConfirmedDate =
          current.datingMethod == DatingMethod.providerConfirmed &&
          (draft.datingMethod != DatingMethod.providerConfirmed ||
              draft.providerConfirmedDueDate !=
                  current.providerConfirmedDueDate);

      if (isReplacingConfirmedDate &&
          !confirmReplacingProviderConfirmedDate) {
        throw const ProviderConfirmedDateChangeRequiresConfirmation();
      }

      final validation = DueDateCalculatorService.validate(draft, now: now);
      if (validation != null) {
        throw ArgumentError(validation);
      }

      final recordToSave = DueDateCalculatorService.prepareForSave(
        draft,
        now: now,
      );

      await repository.updatePregnancy(recordToSave);
      ref.invalidate(dueDateCalculatorPregnancyProvider);
      state = const AsyncData(null);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  /// Re-reads the permanent pregnancy record and, if necessary, initializes
  /// it from onboarding. Useful for an explicit refresh action.
  Future<PregnancyRecord?> refresh() async {
    final repository = ref.read(pregnancyRepositoryProvider);
    final record = await repository.getPregnancy() ??
        await repository.initializeFromOnboarding();
    ref.invalidate(dueDateCalculatorPregnancyProvider);
    return record;
  }
}
