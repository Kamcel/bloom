
import 'package:bloom/features/my_pregnancy/data/content/pregnancy_exercise_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_exercise.dart';
import 'package:bloom/features/my_pregnancy/data/repository/pregnancy_exercise_repository.dart';

class PregnancyExerciseRepositoryImplementation
    implements PregnancyExerciseRepository {
  PregnancyExerciseRepositoryImplementation({
    required this.dataSource,
  });

  final PregnancyExerciseDataSource dataSource;

  @override
  Future<List<PregnancyExercise>> getExercises() {
    return dataSource.getExercises();
  }
}
