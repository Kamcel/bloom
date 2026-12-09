// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'due_date_calculator_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads the permanent pregnancy record, initializing it from completed
/// onboarding only when no permanent record exists yet.
///
/// The repository stream then keeps the calculator in sync with updates made
/// elsewhere in Bloom (for example, My Pregnancy).

@ProviderFor(dueDateCalculatorPregnancy)
final dueDateCalculatorPregnancyProvider =
    DueDateCalculatorPregnancyProvider._();

/// Loads the permanent pregnancy record, initializing it from completed
/// onboarding only when no permanent record exists yet.
///
/// The repository stream then keeps the calculator in sync with updates made
/// elsewhere in Bloom (for example, My Pregnancy).

final class DueDateCalculatorPregnancyProvider
    extends
        $FunctionalProvider<
          AsyncValue<PregnancyRecord?>,
          PregnancyRecord?,
          Stream<PregnancyRecord?>
        >
    with $FutureModifier<PregnancyRecord?>, $StreamProvider<PregnancyRecord?> {
  /// Loads the permanent pregnancy record, initializing it from completed
  /// onboarding only when no permanent record exists yet.
  ///
  /// The repository stream then keeps the calculator in sync with updates made
  /// elsewhere in Bloom (for example, My Pregnancy).
  DueDateCalculatorPregnancyProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dueDateCalculatorPregnancyProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dueDateCalculatorPregnancyHash();

  @$internal
  @override
  $StreamProviderElement<PregnancyRecord?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<PregnancyRecord?> create(Ref ref) {
    return dueDateCalculatorPregnancy(ref);
  }
}

String _$dueDateCalculatorPregnancyHash() =>
    r'b3604be321c48c36244c14fc29c805e80cf39789';
