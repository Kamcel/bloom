// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pregnancy_reference_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PregnancyReferenceRange _$PregnancyReferenceRangeFromJson(
  Map<String, dynamic> json,
) => _PregnancyReferenceRange(
  minValue: (json['minValue'] as num).toDouble(),
  maxValue: (json['maxValue'] as num).toDouble(),
  unit: json['unit'] as String,
  referenceWeeks: json['referenceWeeks'] as String?,
  note: json['note'] as String?,
  source: MedicalSource.fromJson(json['source'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PregnancyReferenceRangeToJson(
  _PregnancyReferenceRange instance,
) => <String, dynamic>{
  'minValue': instance.minValue,
  'maxValue': instance.maxValue,
  'unit': instance.unit,
  'referenceWeeks': instance.referenceWeeks,
  'note': instance.note,
  'source': instance.source.toJson(),
};

_PregnancyReferenceValue _$PregnancyReferenceValueFromJson(
  Map<String, dynamic> json,
) => _PregnancyReferenceValue(
  value: (json['value'] as num).toDouble(),
  unit: json['unit'] as String,
  note: json['note'] as String?,
  medicalSource: MedicalSource.fromJson(
    json['medicalSource'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PregnancyReferenceValueToJson(
  _PregnancyReferenceValue instance,
) => <String, dynamic>{
  'value': instance.value,
  'unit': instance.unit,
  'note': instance.note,
  'medicalSource': instance.medicalSource.toJson(),
};
