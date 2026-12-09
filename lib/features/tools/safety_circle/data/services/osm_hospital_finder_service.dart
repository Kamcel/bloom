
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

  static const _timeout = Duration(seconds: 25);
  static const _maxResults = 30;

  @override
  String get sourceName => 'OpenStreetMap contributors';

  void dispose() => _client.close();

  @override
  Future<GeoPlace> findPlace(String query) async {
    final trimmedQuery = query.trim();

    if (trimmedQuery.isEmpty) {
      throw const HospitalSearchException(
        HospitalSearchFailure.placeNotFound,
      );
    }

    final uri = Uri.https(
      'nominatim.openstreetmap.org',
      '/search',
      {
        'q': trimmedQuery,
        'format': 'jsonv2',
        'limit': '1',
        'countrycodes': countryCode,
      },
    );

    debugPrint('[OsmFinder] findPlace query=$trimmedQuery');

    final body = await _send(
      () => _client.get(
        uri,
        headers: {
          'User-Agent': userAgent,
          'Accept': 'application/json',
          'Accept-Language': 'en',
        },
      ),
    );

    final decoded = jsonDecode(body);

    if (decoded is! List || decoded.isEmpty) {
      debugPrint('[OsmFinder] findPlace returned no results.');

      throw const HospitalSearchException(
        HospitalSearchFailure.placeNotFound,
      );
    }

    final first = decoded.first as Map<String, dynamic>;

    final latitude = double.tryParse('${first['lat']}');
    final longitude = double.tryParse('${first['lon']}');

    if (latitude == null || longitude == null) {
      debugPrint('[OsmFinder] Invalid coordinates in response: $first');

      throw const HospitalSearchException(
        HospitalSearchFailure.placeNotFound,
      );
    }

    final name = _text(first['name']);

    return GeoPlace(
      label: name ?? trimmedQuery,
      latitude: latitude,
      longitude: longitude,
    );
  }

  @override
  Future<List<HospitalSearchResult>> searchNear({
    required double latitude,
    required double longitude,
  }) async {
    final around = '(around:$radiusMeters,$latitude,$longitude)';

    final query = '''
[out:json][timeout:25];
(
  nwr["amenity"="hospital"]$around;
  nwr["healthcare"="hospital"]$around;
  nwr["amenity"="clinic"]["name"]$around;
);
out center tags 80;
''';

    debugPrint(
      '[OsmFinder] searchNear lat=$latitude lon=$longitude',
    );

    final body = await _send(
      () => _client.post(
        Uri.https('overpass-api.de', '/api/interpreter'),
        headers: {
          'User-Agent': userAgent,
          'Accept': 'application/json',
        },
        body: {'data': query},
      ),
    );

    final decoded = jsonDecode(body);

    if (decoded is! Map<String, dynamic>) {
      throw const HospitalSearchException(
        HospitalSearchFailure.serviceError,
      );
    }

    final elements = (decoded['elements'] as List?) ?? const [];

    debugPrint(
      '[OsmFinder] searchNear raw elements=${elements.length}',
    );

    final seen = <String>{};
    final results = <HospitalSearchResult>[];

    for (final element in elements) {
      if (element is! Map<String, dynamic>) continue;

      final tags = (element['tags'] as Map?)
          ?.cast<String, dynamic>();

      if (tags == null) continue;

      final name = _text(tags['name']);

      if (name == null) continue;

      final center = element['center'] as Map<String, dynamic>?;

      final lat = (element['lat'] ?? center?['lat']) as num?;
      final lon = (element['lon'] ?? center?['lon']) as num?;

      if (lat == null || lon == null) continue;

      final id = '${element['type']}/${element['id']}';

      if (!seen.add(id)) continue;

      results.add(
        HospitalSearchResult(
          id: id,
          name: name,
          latitude: lat.toDouble(),
          longitude: lon.toDouble(),
          sourceName: sourceName,
          address: _address(tags),
          town:
              _text(tags['addr:city']) ??
              _text(tags['addr:town']) ??
              _text(tags['addr:suburb']),
          lga:
              _text(tags['addr:county']) ??
              _text(tags['addr:district']),
          phoneNumber: _phone(tags),
          isOpen24Hours: _text(tags['opening_hours']) == '24/7',
          distanceKm: _distanceKm(
            latitude,
            longitude,
            lat.toDouble(),
            lon.toDouble(),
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

    final limited = results.take(_maxResults).toList(
      growable: false,
    );

    debugPrint(
      '[OsmFinder] searchNear parsed results=${limited.length}',
    );

    return limited;
  }

  Future<String> _send(
    Future<http.Response> Function() request,
  ) async {
    try {
      final response = await request().timeout(_timeout);

      if (response.statusCode != 200) {
        final preview = _preview(response.body);

        debugPrint(
          '[OsmFinder] HTTP ${response.statusCode} '
          'body=$preview',
        );

        debugPrint(
          '[OsmFinder] Response headers: ${response.headers}',
        );

        _log(
          'HTTP ${response.statusCode}: $preview',
        );

        throw const HospitalSearchException(
          HospitalSearchFailure.serviceError,
        );
      }

      return utf8.decode(response.bodyBytes);
    } on HospitalSearchException {
      rethrow;
    } on SocketException catch (error) {
      debugPrint(
        '[OsmFinder] SocketException: $error',
      );

      _log('SocketException: $error');

      throw const HospitalSearchException(
        HospitalSearchFailure.offline,
      );
    } on http.ClientException catch (error) {
      debugPrint(
        '[OsmFinder] ClientException: $error',
      );

      _log('ClientException: $error');

      throw const HospitalSearchException(
        HospitalSearchFailure.offline,
      );
    } on TimeoutException catch (error) {
      debugPrint(
        '[OsmFinder] TimeoutException: $error',
      );

      _log('Timed out after $_timeout');

      throw const HospitalSearchException(
        HospitalSearchFailure.timedOut,
      );
    }
  }

  static void _log(String message) {
    if (kDebugMode) {
      debugPrint('[HospitalFinder] $message');
    }
  }

  static String _preview(String body) {
    return body.length > 200
        ? '${body.substring(0, 200)}...'
        : body;
  }

  static String? _text(Object? value) {
    final text = value?.toString().trim();

    return text == null || text.isEmpty ? null : text;
  }

  static String? _phone(Map<String, dynamic> tags) {
    final raw =
        _text(tags['phone']) ??
        _text(tags['contact:phone']);

    if (raw == null) return null;

    return raw.split(';').first.trim();
  }

  static String? _address(Map<String, dynamic> tags) {
    final full = _text(tags['addr:full']);

    if (full != null) return full;

    final streetParts = [
      _text(tags['addr:housenumber']),
      _text(tags['addr:street']),
    ].whereType<String>().toList();

    if (streetParts.isEmpty) return null;

    return streetParts.join(' ');
  }

  static double _distanceKm(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadiusKm = 6371.0;

    double rad(double degrees) => degrees * math.pi / 180;

    final dLat = rad(lat2 - lat1);
    final dLon = rad(lon2 - lon1);

    final a =
        math.pow(math.sin(dLat / 2), 2) +
        math.cos(rad(lat1)) *
            math.cos(rad(lat2)) *
            math.pow(math.sin(dLon / 2), 2);

    return earthRadiusKm *
        2 *
        math.atan2(
          math.sqrt(a),
          math.sqrt(1 - a),
        );
  }
}
