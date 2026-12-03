import 'package:bloom/features/my_pregnancy/data/models/pregnancy_measurement.dart';
import 'package:bloom/features/my_pregnancy/data/models/pregnancy_week_data.dart';

const String notAvailableText = 'Not available';

String formatNumber(num value) {
  return value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toString();
}

String formatMeasurement(PregnancyMeasurement? measurement) {
  if (measurement == null) return notAvailableText;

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

/// [range] is left dynamic because it is whichever range model the week
/// data uses (it needs minValue, maxValue and unit).
String formatRange(dynamic range) {
  if (range == null) return notAvailableText;

  return '${formatNumber(range.minValue)}–'
      '${formatNumber(range.maxValue)} ${range.unit}';
}

String formatHeartRate(PregnancyWeekData week) {
  final range = week.fetalHeartRateRange;
  if (range != null) return formatRange(range);

  final estimate = week.fetalHeartRateEstimate;
  if (estimate != null) {
    return '${formatNumber(estimate.value)} ${estimate.unit}';
  }

  return notAvailableText;
}
