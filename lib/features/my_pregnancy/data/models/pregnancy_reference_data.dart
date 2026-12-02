import 'package:bloom/features/my_pregnancy/data/models/medical_source.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pregnancy_reference_data.freezed.dart';
part 'pregnancy_reference_data.g.dart';

// E -- Entity: PregnancyReferenceRange represents a description
@freezed
abstract class PregnancyReferenceRange with _$PregnancyReferenceRange {
  @JsonSerializable(explicitToJson: true)
  const factory PregnancyReferenceRange({
    required double minValue,
    required double maxValue,
    required String unit,
    String? referenceWeek,
    String? note,
    required MedicalSource medicalSource,
  }) = _PregnancyReferenceRange;

  factory PregnancyReferenceRange.fromJson(Map<String, dynamic> json) =>
      _$PregnancyReferenceRangeFromJson(json);
}

@freezed
abstract class PregnancyReferenceValue with _$PregnancyReferenceValue {
  @JsonSerializable(explicitToJson: true)
  const factory PregnancyReferenceValue({
    required double value,
    required String unit,
    String? note,
    required MedicalSource medicalSource,
  }) = _PregnancyReferenceValue;

  factory PregnancyReferenceValue.fromJson(Map<String, dynamic> json) =>
      _$PregnancyReferenceValueFromJson(json);
}
