import 'package:bloom/features/tools/safety_circle/data/services/hospital_finder_service.dart';
import 'package:bloom/features/tools/safety_circle/data/services/osm_hospital_finder_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'hospital_finder_provider.g.dart';

/// The one place that decides where hospital results come from.
/// Return a different [HospitalFinderService] here to change the source.
@riverpod
OsmHospitalFinderService hospitalFinderService(Ref ref) {
  final service = OsmHospitalFinderService();
  ref.onDispose(service.dispose);
  return service;
}
