// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hospital_finder_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The one place that decides where hospital results come from.
/// Return a different [HospitalFinderService] here to change the source.

@ProviderFor(hospitalFinderService)
final hospitalFinderServiceProvider = HospitalFinderServiceProvider._();

/// The one place that decides where hospital results come from.
/// Return a different [HospitalFinderService] here to change the source.

final class HospitalFinderServiceProvider
    extends
        $FunctionalProvider<
          OsmHospitalFinderService,
          OsmHospitalFinderService,
          OsmHospitalFinderService
        >
    with $Provider<OsmHospitalFinderService> {
  /// The one place that decides where hospital results come from.
  /// Return a different [HospitalFinderService] here to change the source.
  HospitalFinderServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hospitalFinderServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hospitalFinderServiceHash();

  @$internal
  @override
  $ProviderElement<OsmHospitalFinderService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  OsmHospitalFinderService create(Ref ref) {
    return hospitalFinderService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OsmHospitalFinderService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OsmHospitalFinderService>(value),
    );
  }
}

String _$hospitalFinderServiceHash() =>
    r'fb476c5c859b04472db5d59b3561c2ddf65a756a';
