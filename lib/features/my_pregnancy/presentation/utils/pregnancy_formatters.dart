import 'package:bloom/features/my_pregnancy/data/models/pregnancy_measurement.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';

const String notAvailableText = 'Not available';

String formatNumber(num value) {
  return value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toString();
}

String formatMeasurement(
  PregnancyMeasurement? measurement, {
  String notAvailable = notAvailableText,
}) {
  if (measurement == null) return notAvailable;

  final unit = switch (measurement.unit) {
    MeasurementUnit.mm => 'mm',
    MeasurementUnit.cm => 'cm',
    MeasurementUnit.g => 'g',
    MeasurementUnit.kg => 'kg',
    MeasurementUnit.oz => 'oz',
    MeasurementUnit.lb => 'lb',
    _ => '',
  };

  return '${formatNumber(measurement.value)} $unit'.trim();
}

String formatRange(
  dynamic range, {
  String notAvailable = notAvailableText,
}) {
  if (range == null) return notAvailable;

  return '${formatNumber(range.minValue)}–'
      '${formatNumber(range.maxValue)} ${range.unit}';
}

String formatHeartRate(
  PregnancyWeekData week, {
  String notAvailable = notAvailableText,
}) {
  final range = week.fetalHeartRateRange;
  if (range != null) {
    return formatRange(range, notAvailable: notAvailable);
  }

  final estimate = week.fetalHeartRateEstimate;
  if (estimate != null) {
    return '${formatNumber(estimate.value)} ${estimate.unit}';
  }

  return notAvailable;
}