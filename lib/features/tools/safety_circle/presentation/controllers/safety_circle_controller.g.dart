// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'safety_circle_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SafetyCircleController)
final safetyCircleControllerProvider = SafetyCircleControllerProvider._();

final class SafetyCircleControllerProvider
    extends $AsyncNotifierProvider<SafetyCircleController, void> {
  SafetyCircleControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'safetyCircleControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$safetyCircleControllerHash();

  @$internal
  @override
  SafetyCircleController create() => SafetyCircleController();
}

String _$safetyCircleControllerHash() =>
    r'ebc637873a0da3e534fdf1f2424c31f1f498c20f';

abstract class _$SafetyCircleController extends $AsyncNotifier<void> {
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
