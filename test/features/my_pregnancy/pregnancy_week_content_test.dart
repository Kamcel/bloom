import 'package:bloom/features/my_pregnancy/data/content/pregnancy_week_content_data_source_implementation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Pregnancy week localisation', () {
    for (final locale in ['en', 'fr', 'es']) {
      test('loads all 40 weeks in $locale', () async {
        final dataSource = PregnancyWeekContentDataSourceImplementation(
          localeCode: locale,
        );

        final weeks = await dataSource.getPregnancyWeeks();

        expect(weeks, hasLength(40));
        expect(weeks.first.weekNumber, 1);
        expect(weeks.last.weekNumber, 40);

        for (var i = 0; i < weeks.length; i++) {
          expect(weeks[i].weekNumber, i + 1);
          expect(weeks[i].babyDevelopment.title, isNotEmpty);
          expect(weeks[i].babyDevelopment.description, isNotEmpty);
          expect(weeks[i].maternalChanges.title, isNotEmpty);
          expect(weeks[i].maternalChanges.description, isNotEmpty);
          expect(weeks[i].tips, isNotEmpty);
        }
      });
    }

    test('French and Spanish content differ from English', () async {
      final english = await PregnancyWeekContentDataSourceImplementation(
        localeCode: 'en',
      ).getPregnancyWeeks();

      final french = await PregnancyWeekContentDataSourceImplementation(
        localeCode: 'fr',
      ).getPregnancyWeeks();

      final spanish = await PregnancyWeekContentDataSourceImplementation(
        localeCode: 'es',
      ).getPregnancyWeeks();

      expect(
        french.first.babyDevelopment.title,
        isNot(english.first.babyDevelopment.title),
      );

      expect(
        spanish.first.babyDevelopment.title,
        isNot(english.first.babyDevelopment.title),
      );
    });

    test('unsupported locale falls back to English', () async {
      final english = await PregnancyWeekContentDataSourceImplementation(
        localeCode: 'en',
      ).getPregnancyWeeks();

      final unsupported = await PregnancyWeekContentDataSourceImplementation(
        localeCode: 'de',
      ).getPregnancyWeeks();

      expect(
        unsupported.first.babyDevelopment.title,
        english.first.babyDevelopment.title,
      );
    });
  });
}
