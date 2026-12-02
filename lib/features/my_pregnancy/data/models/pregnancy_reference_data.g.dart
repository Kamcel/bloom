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
  referenceWeek: json['referenceWeek'] as String?,
  note: json['note'] as String?,
  medicalSource: MedicalSource.fromJson(
    json['medicalSource'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PregnancyReferenceRangeToJson(
  _PregnancyReferenceRange instance,
) => <String, dynamic>{
  'minValue': instance.minValue,
  'maxValue': instance.maxValue,
  'unit': instance.unit,
  'referenceWeek': instance.referenceWeek,
  'note': instance.note,
  'medicalSource': instance.medicalSource.toJson(),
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
