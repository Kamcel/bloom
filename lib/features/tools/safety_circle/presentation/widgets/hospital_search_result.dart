/// One facility returned by hospital discovery.
///
/// Not persisted. When the mother picks one, the fields that matter are
/// copied into a `SafetyCircleContact` in the hospital slot.
///
/// Every value comes from the search source. Nothing is guessed: a missing
/// phone number or address stays null and the UI says so.
class HospitalSearchResult {
  const HospitalSearchResult({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.sourceName,
    this.address,
    this.town,
    this.lga,
    this.phoneNumber,
    this.isOpen24Hours = false,
    this.distanceKm,
    this.lastVerified,
  });

  /// Stable id from the source, e.g. "way/123456".
  final String id;
  final String name;
  final double latitude;
  final double longitude;

  /// Where the data came from, shown to the mother.
  final String sourceName;

  final String? address;
  final String? town;
  final String? lga;
  final String? phoneNumber;

  /// True only when the source explicitly reports 24-hour service.
  /// This is not a guarantee that the place is open or suitable right now.
  final bool isOpen24Hours;

  /// Straight-line distance from the search centre.
  final double? distanceKm;

  /// When the source says this entry was last checked, if it says at all.
  final DateTime? lastVerified;
}
