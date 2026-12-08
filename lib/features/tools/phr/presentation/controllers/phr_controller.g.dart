// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phr_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PhrController)
final phrControllerProvider = PhrControllerProvider._();

final class PhrControllerProvider
    extends $AsyncNotifierProvider<PhrController, void> {
  PhrControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'phrControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$phrControllerHash();

  @$internal
  @override
  PhrController create() => PhrController();
}

String _$phrControllerHash() => r'095023732d714e97c5b78b067a1870c335db5a0f';

abstract class _$PhrController extends $AsyncNotifier<void> {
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
