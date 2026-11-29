// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pregnancy_info_content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PregnancyInfoContent _$PregnancyInfoContentFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_PregnancyInfoContent', json, ($checkedConvert) {
  final val = _PregnancyInfoContent(
    title: $checkedConvert('title', (v) => v as String),
    description: $checkedConvert('description', (v) => v as String),
    sources: $checkedConvert(
      'sources',
      (v) => (v as List<dynamic>)
          .map((e) => MedicalSource.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$PregnancyInfoContentToJson(
  _PregnancyInfoContent instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': instance.description,
  'sources': instance.sources.map((e) => e.toJson()).toList(),
};
