import 'package:bloom/features/my_pregnancy/data/models/pregnancy_record.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_repository.dart';
import 'package:bloom/features/my_pregnancy/presentation/provider/pregnancy_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'due_date_calculator_provider.g.dart';

/// Loads the permanent pregnancy record, initializing it from completed
/// onboarding only when no permanent record exists yet.
///
/// The repository stream then keeps the calculator in sync with updates made
/// elsewhere in Bloom (for example, My Pregnancy).
@riverpod
Stream<PregnancyRecord?> dueDateCalculatorPregnancy(Ref ref) async* {
  final PregnancyRepository repository = ref.watch(pregnancyRepositoryProvider);

  final initial = await repository.getPregnancy() ??
      await repository.initializeFromOnboarding();
  yield initial;

  yield* repository.watchPregnancy();
}
