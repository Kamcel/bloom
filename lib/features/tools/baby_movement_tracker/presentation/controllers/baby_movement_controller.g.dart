// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'baby_movement_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BabyMovementController)
final babyMovementControllerProvider = BabyMovementControllerProvider._();

final class BabyMovementControllerProvider
    extends $AsyncNotifierProvider<BabyMovementController, void> {
  BabyMovementControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'babyMovementControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$babyMovementControllerHash();

  @$internal
  @override
  BabyMovementController create() => BabyMovementController();
}

String _$babyMovementControllerHash() =>
    r'b158ade8c04ac34d028da45f20b64d33b1e34eb7';

abstract class _$BabyMovementController extends $AsyncNotifier<void> {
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
