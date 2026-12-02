// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pregnancy_week_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PregnancyWeekData _$PregnancyWeekDataFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('_PregnancyWeekData', json, ($checkedConvert) {
  final val = _PregnancyWeekData(
    weekNumber: $checkedConvert('weekNumber', (v) => (v as num).toInt()),
    trimester: $checkedConvert(
      'trimester',
      (v) => $enumDecode(_$TrimesterEnumMap, v),
    ),
    fetalLength: $checkedConvert(
      'fetalLength',
      (v) => v == null
          ? null
          : PregnancyMeasurement.fromJson(v as Map<String, dynamic>),
    ),
    fetalWeight: $checkedConvert(
      'fetalWeight',
      (v) => v == null
          ? null
          : PregnancyMeasurement.fromJson(v as Map<String, dynamic>),
    ),
    hcgRange: $checkedConvert(
      'hcgRange',
      (v) => v == null
          ? null
          : PregnancyReferenceRange.fromJson(v as Map<String, dynamic>),
    ),
    fetalHeartRateEstimate: $checkedConvert(
      'fetalHeartRateEstimate',
      (v) => v == null
          ? null
          : PregnancyReferenceRange.fromJson(v as Map<String, dynamic>),
    ),
    fetalHeartRateRange: $checkedConvert(
      'fetalHeartRateRange',
      (v) => v == null
          ? null
          : PregnancyReferenceRange.fromJson(v as Map<String, dynamic>),
    ),
    fruitName: $checkedConvert('fruitName', (v) => v as String),
    fruitAssetPath: $checkedConvert('fruitAssetPath', (v) => v as String),
    fetalAssetPath: $checkedConvert('fetalAssetPath', (v) => v as String),
    fetalStageLabel: $checkedConvert('fetalStageLabel', (v) => v as String?),
    babyDevelopment: $checkedConvert(
      'babyDevelopment',
      (v) => PregnancyInfoContent.fromJson(v as Map<String, dynamic>),
    ),
    maternalChanges: $checkedConvert(
      'maternalChanges',
      (v) => PregnancyInfoContent.fromJson(v as Map<String, dynamic>),
    ),
    hcgInfo: $checkedConvert(
      'hcgInfo',
      (v) => v == null
          ? null
          : PregnancyInfoContent.fromJson(v as Map<String, dynamic>),
    ),
    fetalHeartRateInfo: $checkedConvert(
      'fetalHeartRateInfo',
      (v) => v == null
          ? null
          : PregnancyInfoContent.fromJson(v as Map<String, dynamic>),
    ),
    fetalMovementInfo: $checkedConvert(
      'fetalMovementInfo',
      (v) => v == null
          ? null
          : PregnancyInfoContent.fromJson(v as Map<String, dynamic>),
    ),
    contractionInfo: $checkedConvert(
      'contractionInfo',
      (v) => v == null
          ? null
          : PregnancyInfoContent.fromJson(v as Map<String, dynamic>),
    ),
    tips: $checkedConvert(
      'tips',
      (v) => (v as List<dynamic>)
          .map((e) => PregnancyInfoContent.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$PregnancyWeekDataToJson(_PregnancyWeekData instance) =>
    <String, dynamic>{
      'weekNumber': instance.weekNumber,
      'trimester': _$TrimesterEnumMap[instance.trimester]!,
      'fetalLength': instance.fetalLength?.toJson(),
      'fetalWeight': instance.fetalWeight?.toJson(),
      'hcgRange': instance.hcgRange?.toJson(),
      'fetalHeartRateEstimate': instance.fetalHeartRateEstimate?.toJson(),
      'fetalHeartRateRange': instance.fetalHeartRateRange?.toJson(),
      'fruitName': instance.fruitName,
      'fruitAssetPath': instance.fruitAssetPath,
      'fetalAssetPath': instance.fetalAssetPath,
      'fetalStageLabel': instance.fetalStageLabel,
      'babyDevelopment': instance.babyDevelopment.toJson(),
      'maternalChanges': instance.maternalChanges.toJson(),
      'hcgInfo': instance.hcgInfo?.toJson(),
      'fetalHeartRateInfo': instance.fetalHeartRateInfo?.toJson(),
      'fetalMovementInfo': instance.fetalMovementInfo?.toJson(),
      'contractionInfo': instance.contractionInfo?.toJson(),
      'tips': instance.tips.map((e) => e.toJson()).toList(),
    };

const _$TrimesterEnumMap = {
  Trimester.first: 'first',
  Trimester.second: 'second',
  Trimester.third: 'third',
};
