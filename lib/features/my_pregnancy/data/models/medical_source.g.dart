// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'medical_source.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MedicalSource _$MedicalSourceFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_MedicalSource', json, ($checkedConvert) {
      final val = _MedicalSource(
        name: $checkedConvert('name', (v) => v as String),
        url: $checkedConvert('url', (v) => v as String),
        publisher: $checkedConvert('publisher', (v) => v as String?),
        publishedDate: $checkedConvert(
          'publishedDate',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MedicalSourceToJson(_MedicalSource instance) =>
    <String, dynamic>{
      'name': instance.name,
      'url': instance.url,
      'publisher': instance.publisher,
      'publishedDate': instance.publishedDate?.toIso8601String(),
    };
