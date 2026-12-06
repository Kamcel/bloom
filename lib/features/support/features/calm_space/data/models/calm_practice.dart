
import 'package:freezed_annotation/freezed_annotation.dart';

part 'calm_practice.freezed.dart';

enum CalmPracticeId {
  deepBellyBreathing,
  bodyScanRelaxation,
  selfCompassion,
  prenatalYogaNidra,
  progressiveMuscleRelaxation,
}

@freezed
abstract class CalmPractice with _$CalmPractice {
  const factory CalmPractice({
    required CalmPracticeId id,
    required String title,
    required String description,
    required int estimatedDurationMinutes,
    required List<String> safetyNotes,
    required List<CalmPracticeStep> steps,
  }) = _CalmPractice;
}

@freezed
abstract class CalmPracticeStep with _$CalmPracticeStep {
  const factory CalmPracticeStep({
    required int stepNumber,
    required String title,
    required String instruction,
  }) = _CalmPracticeStep;
}
