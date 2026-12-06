// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'calm_session_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CalmSessionController)
final calmSessionControllerProvider = CalmSessionControllerProvider._();

final class CalmSessionControllerProvider
    extends $AsyncNotifierProvider<CalmSessionController, void> {
  CalmSessionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'calmSessionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$calmSessionControllerHash();

  @$internal
  @override
  CalmSessionController create() => CalmSessionController();
}

String _$calmSessionControllerHash() =>
    r'929a3f9e3b70bd05ac5047cd4bbf2a9e84b069e3';

abstract class _$CalmSessionController extends $AsyncNotifier<void> {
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
