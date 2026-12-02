
import 'dart:convert';

import 'package:bloom/features/my_pregnancy/data/content/pregnancy_exercise_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_exercise.dart';
import 'package:flutter/services.dart';

class PregnancyExerciseDataSourceImplementation
    implements PregnancyExerciseDataSource {
  static const String _assetPath =
      'lib/features/my_pregnancy/data/content/pregnancy_exercise_content.json';

  @override
  Future<List<PregnancyExercise>> getExercises() async {
    final jsonString = await rootBundle.loadString(_assetPath);
    final decodedJson = jsonDecode(jsonString);

    if (decodedJson is! List) {
      throw const FormatException(
        'Pregnancy exercise content must be a JSON list.',
      );
    }

    final exercises = decodedJson
        .map(
          (item) => PregnancyExercise.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();

    exercises.sort(
      (a, b) => a.weekNumber.compareTo(b.weekNumber),
    );

    return exercises;
  }
}
