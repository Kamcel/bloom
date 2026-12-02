
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_exercise.dart';

abstract class PregnancyExerciseDataSource {
  Future<List<PregnancyExercise>> getExercises();
}
