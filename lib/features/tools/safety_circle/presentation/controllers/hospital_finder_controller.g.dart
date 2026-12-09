// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hospital_finder_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HospitalFinderController)
final hospitalFinderControllerProvider = HospitalFinderControllerProvider._();

final class HospitalFinderControllerProvider
    extends $NotifierProvider<HospitalFinderController, HospitalSearchState> {
  HospitalFinderControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hospitalFinderControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hospitalFinderControllerHash();

  @$internal
  @override
  HospitalFinderController create() => HospitalFinderController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HospitalSearchState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HospitalSearchState>(value),
    );
  }
}

String _$hospitalFinderControllerHash() =>
    r'67432220c2bd749009074ff4ac6884cfc04865b5';

abstract class _$HospitalFinderController
    extends $Notifier<HospitalSearchState> {
  HospitalSearchState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<HospitalSearchState, HospitalSearchState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HospitalSearchState, HospitalSearchState>,
              HospitalSearchState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
