
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:bloom/features/tools/safety_circle/data/services/hospital_finder_service.dart';
import 'package:bloom/features/tools/safety_circle/presentation/widgets/hospital_search_result.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class OsmHospitalFinderService implements HospitalFinderService {
  OsmHospitalFinderService({
    http.Client? client,
    this.countryCode = 'ng',
    this.radiusMeters = 15000,
    this.userAgent = 'BloomApp/1.0',
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final String countryCode;
  final int radiusMeters;
  final String userAgent;

  static const Duration _timeout = Duration(seconds: 20);
  static const int _maxResults = 40;

  static const List<String> _overpassEndpoints = [
    'overpass-api.de',
    'overpass.kumi.systems',
    'overpass.private.coffee',
  ];

  @override
  String get sourceName => 'OpenStreetMap contributors';

  void dispose() => _client.close();

  Map<String, String> get _headers => {
        'User-Agent': userAgent,
        'Accept': 'application/json',
      };

  @override
  Future<GeoPlace> findPlace(String query) async {
    final trimmed = query.trim();

    if (trimmed.isEmpty) {
      throw const HospitalSearchException(
        HospitalSearchFailure.placeNotFound,
      );
    }

    final uri = Uri.https(
      'nominatim.openstreetmap.org',
      '/search',
      {
        'q': trimmed,
        'format': 'jsonv2',
        'limit': '1',
        'countrycodes': countryCode,
        'addressdetails': '1',
      },
    );

    final response = await _request(() => _client.get(
          uri,
          headers: {
            ..._headers,
            'Accept-Language': 'en',
          },
        ));

    final decoded = _decode(response);

    if (decoded is! List || decoded.isEmpty) {
      throw const HospitalSearchException(
        HospitalSearchFailure.placeNotFound,
      );
    }

    final first = decoded.first;
    if (first is! Map) {
      throw const HospitalSearchException(
        HospitalSearchFailure.serviceError,
      );
    }

    final latitude = double.tryParse('${first['lat']}');
    final longitude = double.tryParse('${first['lon']}');

    if (!_validCoordinates(latitude, longitude)) {
      throw const HospitalSearchException(
        HospitalSearchFailure.placeNotFound,
      );
    }

    final address = first['address'];
    final addressMap = address is Map ? address : const <String, dynamic>{};

    final label = _text(first['name']) ??
        _text(addressMap['town']) ??
        _text(addressMap['city']) ??
        _text(addressMap['county']) ??
        trimmed;

    return GeoPlace(
      label: label,
      latitude: latitude!,
      longitude: longitude!,
    );
  }

  @override
  Future<List<HospitalSearchResult>> searchNear({
    required double latitude,
    required double longitude,
  }) async {
    if (!_validCoordinates(latitude, longitude)) {
      throw const HospitalSearchException(
        HospitalSearchFailure.serviceError,
      );
    }

    final query = '''
[out:json][timeout:20];
(
  nwr["amenity"="hospital"](around:$radiusMeters,$latitude,$longitude);
  nwr["healthcare"="hospital"](around:$radiusMeters,$latitude,$longitude);
  nwr["amenity"="clinic"]["name"](around:$radiusMeters,$latitude,$longitude);
  nwr["healthcare"="clinic"]["name"](around:$radiusMeters,$latitude,$longitude);
);
out center tags 100;
''';

    Object? lastError;

    for (final host in _overpassEndpoints) {
      try {
        final uri = Uri.https(host, '/api/interpreter');

        final response = await _request(
          () => _client.post(
            uri,
            headers: {
              ..._headers,
              'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: {'data': query},
          ),
        );

        final decoded = _decode(response);

        if (decoded is! Map || decoded['elements'] is! List) {
          throw const HospitalSearchException(
            HospitalSearchFailure.serviceError,
          );
        }

        return _parseResults(
          decoded['elements'] as List,
          latitude,
          longitude,
        );
      } on HospitalSearchException catch (error) {
        lastError = error;

        if (error.failure == HospitalSearchFailure.offline ||
            error.failure == HospitalSearchFailure.timedOut) {
          continue;
        }

        // Try another Overpass endpoint for service errors too.
        if (error.failure != HospitalSearchFailure.serviceError) {
          rethrow;
        }
      } on FormatException catch (error) {
        lastError = error;
        _log('Invalid Overpass response from $host: $error');
      }
    }

    if (lastError is HospitalSearchException) {
      throw lastError;
    }

    throw const HospitalSearchException(
      HospitalSearchFailure.serviceError,
    );
  }

  List<HospitalSearchResult> _parseResults(
    List elements,
    double centerLatitude,
    double centerLongitude,
  ) {
    final seen = <String>{};
    final results = <HospitalSearchResult>[];

    for (final item in elements) {
      if (item is! Map) continue;

      final tagsValue = item['tags'];
      if (tagsValue is! Map) continue;

      final tags = Map<String, dynamic>.from(tagsValue);
      final name = _text(tags['name']);

      // Do not display unnamed facilities as verified choices.
      if (name == null) continue;

      final centerValue = item['center'];
      final center = centerValue is Map ? centerValue : null;

      final lat = _toDouble(item['lat'] ?? center?['lat']);
      final lon = _toDouble(item['lon'] ?? center?['lon']);

      if (!_validCoordinates(lat, lon)) continue;

      final type = _text(item['type']) ?? 'unknown';
      final id = '$type/${item['id']}';

      if (!seen.add(id)) continue;

      final openingHours = _text(tags['opening_hours']);
      final phone = _text(tags['phone']) ??
          _text(tags['contact:phone']) ??
          _text(tags['contact:mobile']);

      results.add(
        HospitalSearchResult(
          id: id,
          name: name,
          latitude: lat!,
          longitude: lon!,
          sourceName: sourceName,
          address: _address(tags),
          town: _text(tags['addr:city']) ??
              _text(tags['addr:town']) ??
              _text(tags['addr:village']) ??
              _text(tags['addr:suburb']),
          lga: _text(tags['addr:county']) ??
              _text(tags['addr:district']) ??
              _text(tags['addr:state']),
          phoneNumber: phone?.split(';').first.trim(),
          isOpen24Hours: openingHours == '24/7',
          distanceKm: _distanceKm(
            centerLatitude,
            centerLongitude,
            lat,
            lon,
          ),
          lastVerified: DateTime.tryParse(
            _text(tags['check_date']) ?? '',
          ),
        ),
      );
    }

    results.sort(
      (a, b) => (a.distanceKm ?? double.infinity).compareTo(
        b.distanceKm ?? double.infinity,
      ),
    );

    return results.take(_maxResults).toList(growable: false);
  }

  Future<http.Response> _request(
    Future<http.Response> Function() request,
  ) async {
    try {
      final response = await request().timeout(_timeout);

      if (response.statusCode == 200) return response;

      _log('HTTP ${response.statusCode}: ${_preview(response.body)}');

      if (response.statusCode == 408 ||
          response.statusCode == 504 ||
          response.statusCode == 524) {
        throw const HospitalSearchException(
          HospitalSearchFailure.timedOut,
        );
      }

      throw const HospitalSearchException(
        HospitalSearchFailure.serviceError,
      );
    } on HospitalSearchException {
      rethrow;
    } on SocketException catch (error) {
      _log('Network error: $error');
      throw const HospitalSearchException(
        HospitalSearchFailure.offline,
      );
    } on http.ClientException catch (error) {
      _log('HTTP client error: $error');
      throw const HospitalSearchException(
        HospitalSearchFailure.offline,
      );
    } on TimeoutException {
      throw const HospitalSearchException(
        HospitalSearchFailure.timedOut,
      );
    } on FormatException {
      throw const HospitalSearchException(
        HospitalSearchFailure.serviceError,
      );
    }
  }

  dynamic _decode(http.Response response) {
    try {
      return jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException {
      throw const HospitalSearchException(
        HospitalSearchFailure.serviceError,
      );
    }
  }

  static bool _validCoordinates(double? latitude, double? longitude) {
    return latitude != null &&
        longitude != null &&
        latitude.isFinite &&
        longitude.isFinite &&
        latitude >= -90 &&
        latitude <= 90 &&
        longitude >= -180 &&
        longitude <= 180;
  }

  static double? _toDouble(Object? value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '');
  }

  static String? _text(Object? value) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? null : text;
  }

  static String? _address(Map<String, dynamic> tags) {
    final full = _text(tags['addr:full']);
    if (full != null) return full;

    final parts = [
      _text(tags['addr:housenumber']),
      _text(tags['addr:street']),
    ].whereType<String>().toList();

    return parts.isEmpty ? null : parts.join(' ');
  }

  static double _distanceKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadiusKm = 6371.0;

    double radians(double degrees) => degrees * math.pi / 180;

    final dLat = radians(lat2 - lat1);
    final dLon = radians(lon2 - lon1);

    final a = math.pow(math.sin(dLat / 2), 2) +
        math.cos(radians(lat1)) *
            math.cos(radians(lat2)) *
            math.pow(math.sin(dLon / 2), 2);

    final boundedA = a.clamp(0.0, 1.0);

    return earthRadiusKm *
        2 *
        math.atan2(
          math.sqrt(boundedA),
          math.sqrt(1 - boundedA),
        );
  }

  static String _preview(String body) {
    return body.length > 180 ? '${body.substring(0, 180)}…' : body;
  }

  static void _log(String message) {
    if (kDebugMode) {
      debugPrint('[HospitalFinder] $message');
    }
  }
}
 