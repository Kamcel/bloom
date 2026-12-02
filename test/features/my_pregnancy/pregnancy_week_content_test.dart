
import 'package:bloom/features/my_pregnancy/data/content/pregnancy_week_content_data_source_impl.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late PregnancyWeekContentDataSourceImpl dataSource;

  setUp(() {
    dataSource = PregnancyWeekContentDataSourceImpl();
  });

  test('loads all 38 pregnancy weeks', () async {
    final weeks = await dataSource.getPregnancyWeeks();

    expect(weeks, hasLength(38));
    expect(weeks.first.weekNumber, 3);
    expect(weeks.last.weekNumber, 40);

    for (var i = 0; i < weeks.length; i++) {
      expect(weeks[i].weekNumber, i + 3);
    }
  });

  test('parses HCG reference ranges', () async {
    final weeks = await dataSource.getPregnancyWeeks();

    for (final week in weeks) {
      final range = week.hcgRange;

      expect(range, isNotNull,
          reason: 'Missing HCG range for week ${week.weekNumber}');

      expect(range!.minValue, greaterThan(0));
      expect(range.maxValue, greaterThanOrEqualTo(range.minValue));
      expect(range.unit, 'mIU/mL');
      expect(range.source.url, startsWith('https://'));
    }
  });

  test('parses early fetal heart-rate estimates', () async {
    final weeks = await dataSource.getPregnancyWeeks();

    for (final week in weeks.where(
      (w) => w.weekNumber >= 6 && w.weekNumber <= 15,
    )) {
      expect(week.fetalHeartRateEstimate, isNotNull);

      expect(
        week.fetalHeartRateEstimate!.value,
        greaterThan(0),
      );

      expect(week.fetalHeartRateEstimate!.unit, 'bpm');
    }
  });

  test('parses later fetal heart-rate reference ranges', () async {
    final weeks = await dataSource.getPregnancyWeeks();

    for (final week in weeks.where(
      (w) => w.weekNumber >= 16,
    )) {
      final range = week.fetalHeartRateRange;

      expect(range, isNotNull,
          reason: 'Missing heart-rate range for week ${week.weekNumber}');

      expect(range!.minValue, lessThanOrEqualTo(range.maxValue));
      expect(range.unit, 'bpm');
      expect(range.source.url, startsWith('https://'));
    }
  });

  test('preserves existing explanatory content', () async {
    final weeks = await dataSource.getPregnancyWeeks();

    for (final week in weeks) {
      expect(week.babyDevelopment.description, isNotEmpty);
      expect(week.maternalChanges.description, isNotEmpty);
      expect(week.tips, isNotEmpty);
    }
  });
}
