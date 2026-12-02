import 'package:bloom/features/my_pregnancy/data/models/pregnancy_info_content.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_measurement.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_reference_data.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pregnancy_week_data.freezed.dart';
part 'pregnancy_week_data.g.dart';

enum Trimester { first, second, third }

/// Everything Bloom needs to show one pregnancy week.
/// Asset paths are stored per week (repeated across grouped ranges).
@freezed
abstract class PregnancyWeekData with _$PregnancyWeekData {
  @JsonSerializable(checked: true, explicitToJson: true)
  const factory PregnancyWeekData({
    required int weekNumber,
    required Trimester trimester,
    PregnancyMeasurement? fetalLength,
    PregnancyMeasurement? fetalWeight,
    PregnancyReferenceRange? hcgRange,
    PregnancyReferenceValue? fetalHeartRateEstimate,
    PregnancyReferenceRange? fetalHeartRateRange,
    required String fruitName,
    required String fruitAssetPath,
    required String fetalAssetPath,

    /// Honest caption when one image covers a range, e.g. "Weeks 16–19".
    String? fetalStageLabel,
    required PregnancyInfoContent babyDevelopment,
    required PregnancyInfoContent maternalChanges,
    PregnancyInfoContent? hcgInfo,
    PregnancyInfoContent? fetalHeartRateInfo,
    PregnancyInfoContent? fetalMovementInfo,
    PregnancyInfoContent? contractionInfo,
    required List<PregnancyInfoContent> tips,
  }) = _PregnancyWeekData;

  factory PregnancyWeekData.fromJson(Map<String, dynamic> json) =>
      _$PregnancyWeekDataFromJson(json);
}
