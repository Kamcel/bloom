// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hospital_finder_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Drives the Find a hospital screen.
///
/// Auto-dispose on purpose: leaving the screen clears the results.
/// Nothing here writes to the database. Saving a result goes through
/// `SafetyCircleController`.

@ProviderFor(HospitalFinderController)
final hospitalFinderControllerProvider = HospitalFinderControllerProvider._();

/// Drives the Find a hospital screen.
///
/// Auto-dispose on purpose: leaving the screen clears the results.
/// Nothing here writes to the database. Saving a result goes through
/// `SafetyCircleController`.
final class HospitalFinderControllerProvider
    extends $NotifierProvider<HospitalFinderController, HospitalSearchState> {
  /// Drives the Find a hospital screen.
  ///
  /// Auto-dispose on purpose: leaving the screen clears the results.
  /// Nothing here writes to the database. Saving a result goes through
  /// `SafetyCircleController`.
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
    r'87c53aa849b4244466c38f5b9ad7d3b0c071331f';

/// Drives the Find a hospital screen.
///
/// Auto-dispose on purpose: leaving the screen clears the results.
/// Nothing here writes to the database. Saving a result goes through
/// `SafetyCircleController`.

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
