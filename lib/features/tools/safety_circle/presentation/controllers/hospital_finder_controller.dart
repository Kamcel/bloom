
import 'dart:async';

import 'package:bloom/features/tools/safety_circle/data/services/hospital_finder_service.dart';
import 'package:bloom/features/tools/safety_circle/presentation/provider/hospital_finder_provider.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/hospital_search_result.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'hospital_finder_controller.g.dart';

sealed class HospitalSearchState {
  const HospitalSearchState();
}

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
  final String areaLabel;
  final bool showDistance;
  final String sourceName;
}

class HospitalSearchFailed extends HospitalSearchState {
  const HospitalSearchFailed(this.failure);

  final HospitalSearchFailure failure;
}

@riverpod
class HospitalFinderController extends _$HospitalFinderController {
  int _latestRequest = 0;

  @override
  HospitalSearchState build() => const HospitalSearchIdle();

  Future<void> searchNearMe() {
    return _run(() async {
      final position = await _getCurrentPosition();
      final service = ref.read(hospitalFinderServiceProvider);

      final results = await service.searchNear(
        latitude: position.latitude,
        longitude: position.longitude,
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

    if (trimmed.isEmpty) {
      state = const HospitalSearchFailed(
        HospitalSearchFailure.placeNotFound,
      );
      return Future.value();
    }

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

  Future<Position> _getCurrentPosition() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        throw const HospitalSearchException(
          HospitalSearchFailure.locationServiceOff,
        );
      }

      var permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.unableToDetermine) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever) {
        throw const HospitalSearchException(
          HospitalSearchFailure.locationDeniedForever,
        );
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.unableToDetermine) {
        throw const HospitalSearchException(
          HospitalSearchFailure.locationDenied,
        );
      }

      // A recent last-known position can make the search feel faster.
      // It is used only if it is reasonably fresh.
      final lastKnown = await Geolocator.getLastKnownPosition();

      if (lastKnown != null &&
          DateTime.now().difference(lastKnown.timestamp).inMinutes <= 10) {
        return lastKnown;
      }

      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 25),
        ),
      );
    } on HospitalSearchException {
      rethrow;
    } on LocationServiceDisabledException {
      throw const HospitalSearchException(
        HospitalSearchFailure.locationServiceOff,
      );
    } on PermissionDeniedException {
      final permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.deniedForever) {
        throw const HospitalSearchException(
          HospitalSearchFailure.locationDeniedForever,
        );
      }

      throw const HospitalSearchException(
        HospitalSearchFailure.locationDenied,
      );
    } on TimeoutException {
      throw const HospitalSearchException(
        HospitalSearchFailure.locationUnavailable,
      );
    } catch (error, stackTrace) {
      _log('Location lookup failed: $error\n$stackTrace');

      throw const HospitalSearchException(
        HospitalSearchFailure.locationUnavailable,
      );
    }
  }

  Future<void> _run(
    Future<HospitalSearchLoaded> Function() search,
  ) async {
    final request = ++_latestRequest;
    state = const HospitalSearchLoading();

    try {
      final loaded = await search();

      if (request == _latestRequest) {
        state = loaded;
      }
    } on HospitalSearchException catch (error) {
      _log('Search failed: ${error.failure}');

      if (request == _latestRequest) {
        state = HospitalSearchFailed(error.failure);
      }
    } catch (error, stackTrace) {
      _log('Unexpected search error: $error\n$stackTrace');

      if (request == _latestRequest) {
        state = const HospitalSearchFailed(
          HospitalSearchFailure.serviceError,
        );
      }
    }
  }

  static void _log(String message) {
    if (kDebugMode) {
      debugPrint('[HospitalFinderController] $message');
    }
  }
}
