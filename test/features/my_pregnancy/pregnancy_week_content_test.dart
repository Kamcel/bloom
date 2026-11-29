import 'dart:convert';
import 'dart:io';

import 'package:bloom/features/my_pregnancy/data/models/pregnancy_info_content.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_measurement.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:flutter_test/flutter_test.dart';

// Assumption: supported range is weeks 1-42. Change if Bloom decides otherwise.
const _minWeek = 1;
const _maxWeek = 42;

// Trimester convention used here: 1-13 first, 14-27 second, 28+ third.
Trimester _expectedTrimester(int week) => week <= 13
    ? Trimester.first
    : week <= 27
    ? Trimester.second
    : Trimester.third;

void _expectSourced(PregnancyInfoContent block, String where) {
  expect(block.sources, isNotEmpty, reason: '$where has no sources');
  for (final s in block.sources) {
    expect(s.url, startsWith('https://'), reason: '$where: source url');
  }
}

void _expectMeasurementRules(PregnancyMeasurement m, String where) {
  final isLength = m.unit == MeasurementUnit.mm || m.unit == MeasurementUnit.cm;
  if (isLength) {
    expect(m.method, isNotNull, reason: '$where: a length needs a method');
  } else {
    expect(m.method, isNull, reason: '$where: a weight has no method');
  }
  expect(m.value, greaterThan(0), reason: '$where: value must be positive');
}

void main() {
  test('pregnancy_week_content.json parses and every record is valid', () {
    final raw = File(
      'lib/features/my_pregnancy/data/content/pregnancy_week_content.json',
    ).readAsStringSync();
    final weeks = (jsonDecode(raw) as List)
        .map((e) => PregnancyWeekData.fromJson(e as Map<String, dynamic>))
        .toList();

    expect(weeks, isNotEmpty);
    expect(
      weeks.map((w) => w.weekNumber).toSet().length,
      weeks.length,
      reason: 'duplicate week numbers',
    );

    for (final w in weeks) {
      final where = 'week ${w.weekNumber}';
      expect(w.weekNumber, inInclusiveRange(_minWeek, _maxWeek), reason: where);
      expect(w.trimester, _expectedTrimester(w.weekNumber), reason: where);
      expect(w.fruitAssetPath, isNotEmpty, reason: where);
      expect(w.fetalAssetPath, isNotEmpty, reason: where);
      expect(w.tips, isNotEmpty, reason: '$where: no tips');

      _expectSourced(w.babyDevelopment, '$where babyDevelopment');
      _expectSourced(w.maternalChanges, '$where maternalChanges');
      for (final b in [
        w.hcgInfo,
        w.fetalHeartRateInfo,
        w.fetalMovementInfo,
        w.contractionInfo,
      ]) {
        if (b != null) _expectSourced(b, '$where ${b.title}');
      }
      for (final t in w.tips) {
        _expectSourced(t, '$where tip');
      }
      for (final m in [w.fetalLength, w.fetalWeight]) {
        if (m != null) _expectMeasurementRules(m, where);
      }
    }
  });
}
