import 'dart:convert';

import 'package:bloom/features/my_pregnancy/data/models/medical_source.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_info_content.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_measurement.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:json_annotation/json_annotation.dart';

// All values below are TEST FIXTURES, not medical data.
const _source = MedicalSource(
  name: 'TEST SOURCE',
  url: 'https://example.com/test',
);

final _datedSource = MedicalSource(
  name: 'TEST SOURCE',
  url: 'https://example.com/test',
  publisher: 'TEST PUBLISHER',
  publishedDate: DateTime.utc(2024, 1, 15),
);

const _lengthFixture = PregnancyMeasurement(
  value: 1.5,
  unit: MeasurementUnit.cm,
  method: MeasurementMethod.crownRump,
  note: 'TEST FIXTURE ONLY',
  source: _source,
);

const _weightFixture = PregnancyMeasurement(
  value: 2,
  unit: MeasurementUnit.g,
  source: _source,
);

const _info = PregnancyInfoContent(
  title: 'TEST TITLE',
  description: 'TEST DESCRIPTION',
  sources: [_source, _source],
);

const _fullWeek = PregnancyWeekData(
  weekNumber: 16,
  trimester: Trimester.second,
  fetalLength: _lengthFixture,
  fetalWeight: _weightFixture,
  fruitName: 'TEST fruit',
  fruitAssetPath: 'assets/images/TEST_fruit.webp',
  fetalAssetPath: 'assets/images/TEST_fetal.webp',
  fetalStageLabel: 'Weeks 16-19',
  babyDevelopment: _info,
  maternalChanges: _info,
  hcgInfo: _info,
  fetalHeartRateInfo: _info,
  fetalMovementInfo: _info,
  contractionInfo: _info,
  tips: [_info, _info],
);

/// Goes through real JSON text, so nested objects must serialize properly.
Map<String, dynamic> _viaText(Map<String, dynamic> json) =>
    jsonDecode(jsonEncode(json)) as Map<String, dynamic>;

Matcher _checkedErrorOn(String key) =>
    throwsA(isA<CheckedFromJsonException>().having((e) => e.key, 'key', key));

void main() {
  group('MedicalSource', () {
    test('round-trips with all fields', () {
      final back = MedicalSource.fromJson(_viaText(_datedSource.toJson()));
      expect(back, _datedSource);
      expect(back.publishedDate, DateTime.utc(2024, 1, 15));
    });

    test('optional fields may be absent', () {
      final back = MedicalSource.fromJson({'name': 'n', 'url': 'u'});
      expect(back.publisher, isNull);
      expect(back.publishedDate, isNull);
    });

    test('missing required name names the key', () {
      expect(
        () => MedicalSource.fromJson({'url': 'u'}),
        _checkedErrorOn('name'),
      );
    });
  });

  group('PregnancyMeasurement', () {
    test('length keeps value, unit, method, note and nested source', () {
      final back = PregnancyMeasurement.fromJson(
        _viaText(_lengthFixture.toJson()),
      );
      expect(back, _lengthFixture);
      expect(back.method, MeasurementMethod.crownRump);
    });

    test('weight has no method', () {
      final back = PregnancyMeasurement.fromJson(
        _viaText(_weightFixture.toJson()),
      );
      expect(back.method, isNull);
      expect(back.unit, MeasurementUnit.g);
    });

    test('integer JSON numbers parse as double', () {
      final json = _viaText(_weightFixture.toJson())..['value'] = 3;
      expect(PregnancyMeasurement.fromJson(json).value, 3.0);
    });

    test('unknown unit is rejected', () {
      final json = _viaText(_lengthFixture.toJson())..['unit'] = 'stone';
      expect(
        () => PregnancyMeasurement.fromJson(json),
        _checkedErrorOn('unit'),
      );
    });

    test('missing source is rejected', () {
      final json = _viaText(_lengthFixture.toJson())..remove('source');
      expect(
        () => PregnancyMeasurement.fromJson(json),
        _checkedErrorOn('source'),
      );
    });
  });

  group('PregnancyInfoContent', () {
    test('round-trips with multiple sources', () {
      final back = PregnancyInfoContent.fromJson(_viaText(_info.toJson()));
      expect(back, _info);
      expect(back.sources, hasLength(2));
    });

    test('missing sources list is rejected', () {
      final json = _viaText(_info.toJson())..remove('sources');
      expect(
        () => PregnancyInfoContent.fromJson(json),
        _checkedErrorOn('sources'),
      );
    });
  });

  group('PregnancyWeekData', () {
    test('full record round-trips, including nested models and tips', () {
      final back = PregnancyWeekData.fromJson(_viaText(_fullWeek.toJson()));
      expect(back, _fullWeek);
      expect(back.tips, hasLength(2));
      expect(back.fetalLength?.method, MeasurementMethod.crownRump);
    });

    test('record with every optional field absent still parses', () {
      final json = _viaText(_fullWeek.toJson())
        ..remove('fetalLength')
        ..remove('fetalWeight')
        ..remove('fetalStageLabel')
        ..remove('hcgInfo')
        ..remove('fetalHeartRateInfo')
        ..remove('fetalMovementInfo')
        ..remove('contractionInfo');
      final back = PregnancyWeekData.fromJson(json);
      expect(back.fetalLength, isNull);
      expect(back.fetalWeight, isNull);
      expect(back.hcgInfo, isNull);
      expect(back.contractionInfo, isNull);
    });

    test('unknown trimester is rejected', () {
      final json = _viaText(_fullWeek.toJson())..['trimester'] = 'fourth';
      expect(
        () => PregnancyWeekData.fromJson(json),
        _checkedErrorOn('trimester'),
      );
    });

    test('missing tips list is rejected', () {
      final json = _viaText(_fullWeek.toJson())..remove('tips');
      expect(() => PregnancyWeekData.fromJson(json), _checkedErrorOn('tips'));
    });
  });
}
