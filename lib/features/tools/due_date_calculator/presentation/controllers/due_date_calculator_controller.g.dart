// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'due_date_calculator_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DueDateCalculatorController)
final dueDateCalculatorControllerProvider =
    DueDateCalculatorControllerProvider._();

final class DueDateCalculatorControllerProvider
    extends $AsyncNotifierProvider<DueDateCalculatorController, void> {
  DueDateCalculatorControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dueDateCalculatorControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dueDateCalculatorControllerHash();

  @$internal
  @override
  DueDateCalculatorController create() => DueDateCalculatorController();
}

String _$dueDateCalculatorControllerHash() =>
    r'c831ccfb70ae4150b8a5d5257167ec5e5f58f73d';

abstract class _$DueDateCalculatorController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
