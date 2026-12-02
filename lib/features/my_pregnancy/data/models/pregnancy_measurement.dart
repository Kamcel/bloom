import 'package:bloom/features/my_pregnancy/data/models/medical_source.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pregnancy_measurement.freezed.dart';
part 'pregnancy_measurement.g.dart';

enum MeasurementUnit {
  mm,
  cm,
  g,
  kg,
  @JsonValue('in')
  inch,
  oz,
  @JsonValue('lb')
  lb,
}

/// Length measurement methods are NOT interchangeable.
enum MeasurementMethod {
  crownRump,
  @JsonValue('crownHeel')
  crownToHeel,
}

/// A sourced reference value. Bloom never calculates these.
/// The "≈" is added by the presentation layer, never stored here.
@freezed
abstract class PregnancyMeasurement with _$PregnancyMeasurement {
  @JsonSerializable(checked: true, explicitToJson: true)
  const factory PregnancyMeasurement({
    required double value,
    required MeasurementUnit unit,

    /// Set for lengths; null for weights.
    MeasurementMethod? method,
    double? imperialValue,
    MeasurementUnit? imperialUnit,
    String? note,
    required MedicalSource source,
  }) = _PregnancyMeasurement;

  factory PregnancyMeasurement.fromJson(Map<String, dynamic> json) =>
      _$PregnancyMeasurementFromJson(json);
}
