import 'package:bloom/features/tools/safety_circle/presentation/widgets/hospital_search_result.dart';

/// Everything that can go wrong during a hospital search, in terms the UI
/// can turn into a plain-English message.
enum HospitalSearchFailure {
  offline,
  timedOut,
  placeNotFound,
  locationDenied,
  locationDeniedForever,
  locationServiceOff,
  locationUnavailable,
  serviceError,
}

class HospitalSearchException implements Exception {
  const HospitalSearchException(this.failure);

  final HospitalSearchFailure failure;

  @override
  String toString() => 'HospitalSearchException($failure)';
}

/// A resolved town / LGA.
class GeoPlace {
  const GeoPlace({
    required this.label,
    required this.latitude,
    required this.longitude,
  });

  final String label;
  final double latitude;
  final double longitude;
}

/// Hospital discovery boundary.
///
/// The Safety Circle data layer only stores a hospital the mother selected.
/// Finding candidates is this service's job. Swap the implementation in
/// `hospitalFinderServiceProvider` without touching any screen.
abstract interface class HospitalFinderService {
  /// Shown next to results, e.g. "OpenStreetMap contributors".
  String get sourceName;

  /// Turns a town or LGA the mother typed into coordinates.
  Future<GeoPlace> findPlace(String query);

  /// Facilities around a point, nearest first.
  Future<List<HospitalSearchResult>> searchNear({
    required double latitude,
    required double longitude,
  });
}
