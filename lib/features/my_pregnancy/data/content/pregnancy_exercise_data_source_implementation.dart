import 'dart:convert';

import 'package:bloom/features/my_pregnancy/data/content/pregnancy_exercise_data_source.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_exercise.dart';
import 'package:flutter/services.dart';

class PregnancyExerciseDataSourceImplementation
    implements PregnancyExerciseDataSource {
  PregnancyExerciseDataSourceImplementation({
    this.localeCode = 'en',
  });

  final String localeCode;

  static const String _englishAssetPath =
      'lib/features/my_pregnancy/data/content/pregnancy_exercise_content.json';

  String get _localizedAssetPath {
    return switch (localeCode) {
      'fr' =>
        'lib/features/my_pregnancy/data/content/pregnancy_exercise_content_fr.json',
      'es' =>
        'lib/features/my_pregnancy/data/content/pregnancy_exercise_content_es.json',
      _ => _englishAssetPath,
    };
  }

  Future<String> _loadContent() async {
    if (localeCode == 'en') {
      return rootBundle.loadString(_englishAssetPath);
    }

    try {
      return await rootBundle.loadString(_localizedAssetPath);
    } on FlutterError {
      // Use English until the requested translation is available.
      return rootBundle.loadString(_englishAssetPath);
    }
  }

  @override
  Future<List<PregnancyExercise>> getExercises() async {
    final jsonString = await _loadContent();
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