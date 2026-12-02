
import 'package:bloom/features/my_pregnancy/data/models/medical_source.dart';

class PregnancyExercise {
  const PregnancyExercise({
    required this.weekNumber,
    required this.trimester,
    required this.name,
    required this.duration,
    required this.description,
    required this.advantage,
    required this.sources,
  });

  final int weekNumber;
  final int trimester;
  final String name;
  final String duration;
  final String description;
  final String advantage;
  final List<MedicalSource> sources;

  factory PregnancyExercise.fromJson(Map<String, dynamic> json) {
    final rawSources = json['sources'];

    if (rawSources is! List) {
      throw const FormatException(
        'Exercise sources must be a JSON list.',
      );
    }

    return PregnancyExercise(
      weekNumber: json['week'] as int,
      trimester: json['trimester'] as int,
      name: json['name'] as String,
      duration: json['duration'] as String,
      description: json['description'] as String,
      advantage: json['advantage'] as String,
      sources: rawSources
          .map(
            (source) => MedicalSource.fromJson(
              source as Map<String, dynamic>,
            ),
          )
          .toList(growable: false),
    );
  }
}
