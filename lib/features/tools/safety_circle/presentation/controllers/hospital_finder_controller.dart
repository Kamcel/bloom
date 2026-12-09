import 'package:bloom/features/tools/safety_circle/data/services/hospital_finder_service.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/hospital_finder_provider.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/hospital_search_result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:geolocator/geolocator.dart';

part 'hospital_finder_controller.g.dart';

sealed class HospitalSearchState {
  const HospitalSearchState();
}

/// Nothing searched yet.
class HospitalSearchIdle extends HospitalSearchState {
  const HospitalSearchIdle();
}

class HospitalSearchLoading extends HospitalSearchState {
  const HospitalSearchLoading();
}

class HospitalSearchLoaded extends HospitalSearchState {
  const HospitalSearchLoaded({
    required this.results,
    required this.areaLabel,
    required this.showDistance,
    required this.sourceName,
  });

  final List<HospitalSearchResult> results;

  /// "near you" or the town / LGA she typed.
  final String areaLabel;

  /// Distance only means "away from you" for a location search.
  final bool showDistance;

  final String sourceName;
}

class HospitalSearchFailed extends HospitalSearchState {
  const HospitalSearchFailed(this.failure);

  final HospitalSearchFailure failure;
}

/// Drives the Find a hospital screen.
///
/// Auto-dispose on purpose: leaving the screen clears the results.
/// Nothing here writes to the database. Saving a result goes through
/// `SafetyCircleController`.
@riverpod
class HospitalFinderController extends _$HospitalFinderController {
  int _latestRequest = 0;

  @override
  HospitalSearchState build() => const HospitalSearchIdle();

  Future<void> searchNearMe() {
    return _run(() async {
      final here = await Geolocator.getCurrentPosition();

      final service = ref.read(hospitalFinderServiceProvider);
      final results = await service.searchNear(
        latitude: here.latitude,
        longitude: here.longitude,
      );

      return HospitalSearchLoaded(
        results: results,
        areaLabel: 'near you',
        showDistance: true,
        sourceName: service.sourceName,
      );
    });
  }

  Future<void> searchPlace(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return Future.value();

    return _run(() async {
      final service = ref.read(hospitalFinderServiceProvider);
      final place = await service.findPlace(trimmed);
      final results = await service.searchNear(
        latitude: place.latitude,
        longitude: place.longitude,
      );
      return HospitalSearchLoaded(
        results: results,
        areaLabel: 'near ${place.label}',
        showDistance: false,
        sourceName: service.sourceName,
      );
    });
  }

  Future<void> _run(Future<HospitalSearchLoaded> Function() search) async {
    final request = ++_latestRequest;
    state = const HospitalSearchLoading();

    try {
      final loaded = await search();
      if (request == _latestRequest) state = loaded;
    } on HospitalSearchException catch (error) {
      if (request == _latestRequest)
        state = HospitalSearchFailed(error.failure);
    } catch (_) {
      if (request == _latestRequest) {
        state = const HospitalSearchFailed(HospitalSearchFailure.serviceError);
      }
    }
  }
}
