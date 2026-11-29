// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pregnancy_measurement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PregnancyMeasurement _$PregnancyMeasurementFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_PregnancyMeasurement', json, ($checkedConvert) {
  final val = _PregnancyMeasurement(
    value: $checkedConvert('value', (v) => (v as num).toDouble()),
    unit: $checkedConvert(
      'unit',
      (v) => $enumDecode(_$MeasurementUnitEnumMap, v),
    ),
    method: $checkedConvert(
      'method',
      (v) => $enumDecodeNullable(_$MeasurementMethodEnumMap, v),
    ),
    note: $checkedConvert('note', (v) => v as String?),
    source: $checkedConvert(
      'source',
      (v) => MedicalSource.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$PregnancyMeasurementToJson(
  _PregnancyMeasurement instance,
) => <String, dynamic>{
  'value': instance.value,
  'unit': _$MeasurementUnitEnumMap[instance.unit]!,
  'method': _$MeasurementMethodEnumMap[instance.method],
  'note': instance.note,
  'source': instance.source.toJson(),
};

const _$MeasurementUnitEnumMap = {
  MeasurementUnit.mm: 'mm',
  MeasurementUnit.cm: 'cm',
  MeasurementUnit.g: 'g',
  MeasurementUnit.kg: 'kg',
};

const _$MeasurementMethodEnumMap = {
  MeasurementMethod.crownRump: 'crownRump',
  MeasurementMethod.crownToHeel: 'crownToHeel',
};
