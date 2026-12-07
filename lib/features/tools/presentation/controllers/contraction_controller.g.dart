// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contraction_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ContractionController)
final contractionControllerProvider = ContractionControllerProvider._();

final class ContractionControllerProvider
    extends $AsyncNotifierProvider<ContractionController, void> {
  ContractionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'contractionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$contractionControllerHash();

  @$internal
  @override
  ContractionController create() => ContractionController();
}

String _$contractionControllerHash() =>
    r'f7c085cf887efb686f06e2c796ac702a007c52cc';

abstract class _$ContractionController extends $AsyncNotifier<void> {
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
