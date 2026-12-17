import 'package:bloom/features/my_pregnancy/data/content/pregnancy_exercise_data_source_implementation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Pregnancy exercise localisation', () {
    for (final locale in ['en', 'fr', 'es']) {
      test('loads all 40 exercises in $locale', () async {
        final dataSource = PregnancyExerciseDataSourceImplementation(
          localeCode: locale,
        );

        final exercises = await dataSource.getExercises();

        expect(exercises, hasLength(40));

        for (var i = 0; i < exercises.length; i++) {
          final exercise = exercises[i];

          expect(exercise.weekNumber, i + 1);
          expect(exercise.name, isNotEmpty);
          expect(exercise.duration, isNotEmpty);
          expect(exercise.description, isNotEmpty);
          expect(exercise.advantage, isNotEmpty);
          expect(exercise.sources, isNotEmpty);
        }
      });
    }

    test('French and Spanish exercise names are translated', () async {
      final english = await PregnancyExerciseDataSourceImplementation(
        localeCode: 'en',
      ).getExercises();

      final french = await PregnancyExerciseDataSourceImplementation(
        localeCode: 'fr',
      ).getExercises();

      final spanish = await PregnancyExerciseDataSourceImplementation(
        localeCode: 'es',
      ).getExercises();

      expect(french.first.name, isNot(english.first.name));
      expect(spanish.first.name, isNot(english.first.name));
    });
  });
}
