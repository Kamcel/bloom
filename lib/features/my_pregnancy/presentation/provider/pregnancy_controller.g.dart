// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pregnancy_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PregnancyController)
final pregnancyControllerProvider = PregnancyControllerProvider._();

final class PregnancyControllerProvider
    extends $NotifierProvider<PregnancyController, PregnancyState> {
  PregnancyControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pregnancyControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pregnancyControllerHash();

  @$internal
  @override
  PregnancyController create() => PregnancyController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PregnancyState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PregnancyState>(value),
    );
  }
}

String _$pregnancyControllerHash() =>
    r'34d53bfd6b2388b21ca0f509f77f6b9a6e943196';

abstract class _$PregnancyController extends $Notifier<PregnancyState> {
  PregnancyState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PregnancyState, PregnancyState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PregnancyState, PregnancyState>,
              PregnancyState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
