// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pregnancy_week_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PregnancyWeekData {

 int get weekNumber; Trimester get trimester; PregnancyMeasurement? get fetalLength; PregnancyMeasurement? get fetalWeight; PregnancyReferenceRange? get hcgRange; PregnancyReferenceValue? get fetalHeartRateEstimate; PregnancyReferenceRange? get fetalHeartRateRange; String get fruitName; String get fruitAssetPath; String get fetalAssetPath;/// Honest caption when one image covers a range, e.g. "Weeks 16–19".
 String? get fetalStageLabel; PregnancyInfoContent get babyDevelopment; PregnancyInfoContent get maternalChanges; PregnancyInfoContent? get hcgInfo; PregnancyInfoContent? get fetalHeartRateInfo; PregnancyInfoContent? get fetalMovementInfo; PregnancyInfoContent? get contractionInfo; List<PregnancyInfoContent> get tips;
/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PregnancyWeekDataCopyWith<PregnancyWeekData> get copyWith => _$PregnancyWeekDataCopyWithImpl<PregnancyWeekData>(this as PregnancyWeekData, _$identity);

  /// Serializes this PregnancyWeekData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PregnancyWeekData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PregnancyWeekData&&(identical(other.weekNumber, _this.weekNumber) || other.weekNumber == _this.weekNumber)&&(identical(other.trimester, _this.trimester) || other.trimester == _this.trimester)&&(identical(other.fetalLength, _this.fetalLength) || other.fetalLength == _this.fetalLength)&&(identical(other.fetalWeight, _this.fetalWeight) || other.fetalWeight == _this.fetalWeight)&&(identical(other.hcgRange, _this.hcgRange) || other.hcgRange == _this.hcgRange)&&(identical(other.fetalHeartRateEstimate, _this.fetalHeartRateEstimate) || other.fetalHeartRateEstimate == _this.fetalHeartRateEstimate)&&(identical(other.fetalHeartRateRange, _this.fetalHeartRateRange) || other.fetalHeartRateRange == _this.fetalHeartRateRange)&&(identical(other.fruitName, _this.fruitName) || other.fruitName == _this.fruitName)&&(identical(other.fruitAssetPath, _this.fruitAssetPath) || other.fruitAssetPath == _this.fruitAssetPath)&&(identical(other.fetalAssetPath, _this.fetalAssetPath) || other.fetalAssetPath == _this.fetalAssetPath)&&(identical(other.fetalStageLabel, _this.fetalStageLabel) || other.fetalStageLabel == _this.fetalStageLabel)&&(identical(other.babyDevelopment, _this.babyDevelopment) || other.babyDevelopment == _this.babyDevelopment)&&(identical(other.maternalChanges, _this.maternalChanges) || other.maternalChanges == _this.maternalChanges)&&(identical(other.hcgInfo, _this.hcgInfo) || other.hcgInfo == _this.hcgInfo)&&(identical(other.fetalHeartRateInfo, _this.fetalHeartRateInfo) || other.fetalHeartRateInfo == _this.fetalHeartRateInfo)&&(identical(other.fetalMovementInfo, _this.fetalMovementInfo) || other.fetalMovementInfo == _this.fetalMovementInfo)&&(identical(other.contractionInfo, _this.contractionInfo) || other.contractionInfo == _this.contractionInfo)&&const DeepCollectionEquality().equals(other.tips, _this.tips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PregnancyWeekData;
  return Object.hash(runtimeType,_this.weekNumber,_this.trimester,_this.fetalLength,_this.fetalWeight,_this.hcgRange,_this.fetalHeartRateEstimate,_this.fetalHeartRateRange,_this.fruitName,_this.fruitAssetPath,_this.fetalAssetPath,_this.fetalStageLabel,_this.babyDevelopment,_this.maternalChanges,_this.hcgInfo,_this.fetalHeartRateInfo,_this.fetalMovementInfo,_this.contractionInfo,const DeepCollectionEquality().hash(_this.tips));
}

@override
String toString() {
  final _this = this as PregnancyWeekData;
  return 'PregnancyWeekData(weekNumber: ${_this.weekNumber}, trimester: ${_this.trimester}, fetalLength: ${_this.fetalLength}, fetalWeight: ${_this.fetalWeight}, hcgRange: ${_this.hcgRange}, fetalHeartRateEstimate: ${_this.fetalHeartRateEstimate}, fetalHeartRateRange: ${_this.fetalHeartRateRange}, fruitName: ${_this.fruitName}, fruitAssetPath: ${_this.fruitAssetPath}, fetalAssetPath: ${_this.fetalAssetPath}, fetalStageLabel: ${_this.fetalStageLabel}, babyDevelopment: ${_this.babyDevelopment}, maternalChanges: ${_this.maternalChanges}, hcgInfo: ${_this.hcgInfo}, fetalHeartRateInfo: ${_this.fetalHeartRateInfo}, fetalMovementInfo: ${_this.fetalMovementInfo}, contractionInfo: ${_this.contractionInfo}, tips: ${_this.tips})';
}


}

/// @nodoc
abstract mixin class $PregnancyWeekDataCopyWith<$Res>  {
  factory $PregnancyWeekDataCopyWith(PregnancyWeekData value, $Res Function(PregnancyWeekData) _then) = _$PregnancyWeekDataCopyWithImpl;
@useResult
$Res call({
 int weekNumber, Trimester trimester, PregnancyMeasurement? fetalLength, PregnancyMeasurement? fetalWeight, PregnancyReferenceRange? hcgRange, PregnancyReferenceValue? fetalHeartRateEstimate, PregnancyReferenceRange? fetalHeartRateRange, String fruitName, String fruitAssetPath, String fetalAssetPath, String? fetalStageLabel, PregnancyInfoContent babyDevelopment, PregnancyInfoContent maternalChanges, PregnancyInfoContent? hcgInfo, PregnancyInfoContent? fetalHeartRateInfo, PregnancyInfoContent? fetalMovementInfo, PregnancyInfoContent? contractionInfo, List<PregnancyInfoContent> tips
});


$PregnancyMeasurementCopyWith<$Res>? get fetalLength;$PregnancyMeasurementCopyWith<$Res>? get fetalWeight;$PregnancyReferenceRangeCopyWith<$Res>? get hcgRange;$PregnancyReferenceValueCopyWith<$Res>? get fetalHeartRateEstimate;$PregnancyReferenceRangeCopyWith<$Res>? get fetalHeartRateRange;$PregnancyInfoContentCopyWith<$Res> get babyDevelopment;$PregnancyInfoContentCopyWith<$Res> get maternalChanges;$PregnancyInfoContentCopyWith<$Res>? get hcgInfo;$PregnancyInfoContentCopyWith<$Res>? get fetalHeartRateInfo;$PregnancyInfoContentCopyWith<$Res>? get fetalMovementInfo;$PregnancyInfoContentCopyWith<$Res>? get contractionInfo;

}
/// @nodoc
class _$PregnancyWeekDataCopyWithImpl<$Res>
    implements $PregnancyWeekDataCopyWith<$Res> {
  _$PregnancyWeekDataCopyWithImpl(this._self, this._then);

  final PregnancyWeekData _self;
  final $Res Function(PregnancyWeekData) _then;

/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weekNumber = null,Object? trimester = null,Object? fetalLength = freezed,Object? fetalWeight = freezed,Object? hcgRange = freezed,Object? fetalHeartRateEstimate = freezed,Object? fetalHeartRateRange = freezed,Object? fruitName = null,Object? fruitAssetPath = null,Object? fetalAssetPath = null,Object? fetalStageLabel = freezed,Object? babyDevelopment = null,Object? maternalChanges = null,Object? hcgInfo = freezed,Object? fetalHeartRateInfo = freezed,Object? fetalMovementInfo = freezed,Object? contractionInfo = freezed,Object? tips = null,}) {
  return _then(PregnancyWeekData(
weekNumber: null == weekNumber ? _self.weekNumber : weekNumber // ignore: cast_nullable_to_non_nullable
as int,trimester: null == trimester ? _self.trimester : trimester // ignore: cast_nullable_to_non_nullable
as Trimester,fetalLength: freezed == fetalLength ? _self.fetalLength : fetalLength // ignore: cast_nullable_to_non_nullable
as PregnancyMeasurement?,fetalWeight: freezed == fetalWeight ? _self.fetalWeight : fetalWeight // ignore: cast_nullable_to_non_nullable
as PregnancyMeasurement?,hcgRange: freezed == hcgRange ? _self.hcgRange : hcgRange // ignore: cast_nullable_to_non_nullable
as PregnancyReferenceRange?,fetalHeartRateEstimate: freezed == fetalHeartRateEstimate ? _self.fetalHeartRateEstimate : fetalHeartRateEstimate // ignore: cast_nullable_to_non_nullable
as PregnancyReferenceValue?,fetalHeartRateRange: freezed == fetalHeartRateRange ? _self.fetalHeartRateRange : fetalHeartRateRange // ignore: cast_nullable_to_non_nullable
as PregnancyReferenceRange?,fruitName: null == fruitName ? _self.fruitName : fruitName // ignore: cast_nullable_to_non_nullable
as String,fruitAssetPath: null == fruitAssetPath ? _self.fruitAssetPath : fruitAssetPath // ignore: cast_nullable_to_non_nullable
as String,fetalAssetPath: null == fetalAssetPath ? _self.fetalAssetPath : fetalAssetPath // ignore: cast_nullable_to_non_nullable
as String,fetalStageLabel: freezed == fetalStageLabel ? _self.fetalStageLabel : fetalStageLabel // ignore: cast_nullable_to_non_nullable
as String?,babyDevelopment: null == babyDevelopment ? _self.babyDevelopment : babyDevelopment // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent,maternalChanges: null == maternalChanges ? _self.maternalChanges : maternalChanges // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent,hcgInfo: freezed == hcgInfo ? _self.hcgInfo : hcgInfo // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent?,fetalHeartRateInfo: freezed == fetalHeartRateInfo ? _self.fetalHeartRateInfo : fetalHeartRateInfo // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent?,fetalMovementInfo: freezed == fetalMovementInfo ? _self.fetalMovementInfo : fetalMovementInfo // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent?,contractionInfo: freezed == contractionInfo ? _self.contractionInfo : contractionInfo // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent?,tips: null == tips ? _self.tips : tips // ignore: cast_nullable_to_non_nullable
as List<PregnancyInfoContent>,
  ));
}
/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyMeasurementCopyWith<$Res>? get fetalLength {
    if (_self.fetalLength == null) {
    return null;
  }

  return $PregnancyMeasurementCopyWith<$Res>(_self.fetalLength!, (value) {
    return _then(_self.copyWith(fetalLength: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyMeasurementCopyWith<$Res>? get fetalWeight {
    if (_self.fetalWeight == null) {
    return null;
  }

  return $PregnancyMeasurementCopyWith<$Res>(_self.fetalWeight!, (value) {
    return _then(_self.copyWith(fetalWeight: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyReferenceRangeCopyWith<$Res>? get hcgRange {
    if (_self.hcgRange == null) {
    return null;
  }

  return $PregnancyReferenceRangeCopyWith<$Res>(_self.hcgRange!, (value) {
    return _then(_self.copyWith(hcgRange: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyReferenceValueCopyWith<$Res>? get fetalHeartRateEstimate {
    if (_self.fetalHeartRateEstimate == null) {
    return null;
  }

  return $PregnancyReferenceValueCopyWith<$Res>(_self.fetalHeartRateEstimate!, (value) {
    return _then(_self.copyWith(fetalHeartRateEstimate: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyReferenceRangeCopyWith<$Res>? get fetalHeartRateRange {
    if (_self.fetalHeartRateRange == null) {
    return null;
  }

  return $PregnancyReferenceRangeCopyWith<$Res>(_self.fetalHeartRateRange!, (value) {
    return _then(_self.copyWith(fetalHeartRateRange: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res> get babyDevelopment {
  
  return $PregnancyInfoContentCopyWith<$Res>(_self.babyDevelopment, (value) {
    return _then(_self.copyWith(babyDevelopment: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res> get maternalChanges {
  
  return $PregnancyInfoContentCopyWith<$Res>(_self.maternalChanges, (value) {
    return _then(_self.copyWith(maternalChanges: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res>? get hcgInfo {
    if (_self.hcgInfo == null) {
    return null;
  }

  return $PregnancyInfoContentCopyWith<$Res>(_self.hcgInfo!, (value) {
    return _then(_self.copyWith(hcgInfo: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res>? get fetalHeartRateInfo {
    if (_self.fetalHeartRateInfo == null) {
    return null;
  }

  return $PregnancyInfoContentCopyWith<$Res>(_self.fetalHeartRateInfo!, (value) {
    return _then(_self.copyWith(fetalHeartRateInfo: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res>? get fetalMovementInfo {
    if (_self.fetalMovementInfo == null) {
    return null;
  }

  return $PregnancyInfoContentCopyWith<$Res>(_self.fetalMovementInfo!, (value) {
    return _then(_self.copyWith(fetalMovementInfo: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res>? get contractionInfo {
    if (_self.contractionInfo == null) {
    return null;
  }

  return $PregnancyInfoContentCopyWith<$Res>(_self.contractionInfo!, (value) {
    return _then(_self.copyWith(contractionInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [PregnancyWeekData].
extension PregnancyWeekDataPatterns on PregnancyWeekData {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PregnancyWeekData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PregnancyWeekData() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PregnancyWeekData value)  $default,){
final _that = this;
switch (_that) {
case _PregnancyWeekData():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PregnancyWeekData value)?  $default,){
final _that = this;
switch (_that) {
case _PregnancyWeekData() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int weekNumber,  Trimester trimester,  PregnancyMeasurement? fetalLength,  PregnancyMeasurement? fetalWeight,  PregnancyReferenceRange? hcgRange,  PregnancyReferenceValue? fetalHeartRateEstimate,  PregnancyReferenceRange? fetalHeartRateRange,  String fruitName,  String fruitAssetPath,  String fetalAssetPath,  String? fetalStageLabel,  PregnancyInfoContent babyDevelopment,  PregnancyInfoContent maternalChanges,  PregnancyInfoContent? hcgInfo,  PregnancyInfoContent? fetalHeartRateInfo,  PregnancyInfoContent? fetalMovementInfo,  PregnancyInfoContent? contractionInfo,  List<PregnancyInfoContent> tips)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PregnancyWeekData() when $default != null:
return $default(_that.weekNumber,_that.trimester,_that.fetalLength,_that.fetalWeight,_that.hcgRange,_that.fetalHeartRateEstimate,_that.fetalHeartRateRange,_that.fruitName,_that.fruitAssetPath,_that.fetalAssetPath,_that.fetalStageLabel,_that.babyDevelopment,_that.maternalChanges,_that.hcgInfo,_that.fetalHeartRateInfo,_that.fetalMovementInfo,_that.contractionInfo,_that.tips);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int weekNumber,  Trimester trimester,  PregnancyMeasurement? fetalLength,  PregnancyMeasurement? fetalWeight,  PregnancyReferenceRange? hcgRange,  PregnancyReferenceValue? fetalHeartRateEstimate,  PregnancyReferenceRange? fetalHeartRateRange,  String fruitName,  String fruitAssetPath,  String fetalAssetPath,  String? fetalStageLabel,  PregnancyInfoContent babyDevelopment,  PregnancyInfoContent maternalChanges,  PregnancyInfoContent? hcgInfo,  PregnancyInfoContent? fetalHeartRateInfo,  PregnancyInfoContent? fetalMovementInfo,  PregnancyInfoContent? contractionInfo,  List<PregnancyInfoContent> tips)  $default,) {final _that = this;
switch (_that) {
case _PregnancyWeekData():
return $default(_that.weekNumber,_that.trimester,_that.fetalLength,_that.fetalWeight,_that.hcgRange,_that.fetalHeartRateEstimate,_that.fetalHeartRateRange,_that.fruitName,_that.fruitAssetPath,_that.fetalAssetPath,_that.fetalStageLabel,_that.babyDevelopment,_that.maternalChanges,_that.hcgInfo,_that.fetalHeartRateInfo,_that.fetalMovementInfo,_that.contractionInfo,_that.tips);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int weekNumber,  Trimester trimester,  PregnancyMeasurement? fetalLength,  PregnancyMeasurement? fetalWeight,  PregnancyReferenceRange? hcgRange,  PregnancyReferenceValue? fetalHeartRateEstimate,  PregnancyReferenceRange? fetalHeartRateRange,  String fruitName,  String fruitAssetPath,  String fetalAssetPath,  String? fetalStageLabel,  PregnancyInfoContent babyDevelopment,  PregnancyInfoContent maternalChanges,  PregnancyInfoContent? hcgInfo,  PregnancyInfoContent? fetalHeartRateInfo,  PregnancyInfoContent? fetalMovementInfo,  PregnancyInfoContent? contractionInfo,  List<PregnancyInfoContent> tips)?  $default,) {final _that = this;
switch (_that) {
case _PregnancyWeekData() when $default != null:
return $default(_that.weekNumber,_that.trimester,_that.fetalLength,_that.fetalWeight,_that.hcgRange,_that.fetalHeartRateEstimate,_that.fetalHeartRateRange,_that.fruitName,_that.fruitAssetPath,_that.fetalAssetPath,_that.fetalStageLabel,_that.babyDevelopment,_that.maternalChanges,_that.hcgInfo,_that.fetalHeartRateInfo,_that.fetalMovementInfo,_that.contractionInfo,_that.tips);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(checked: true, explicitToJson: true)
class _PregnancyWeekData implements PregnancyWeekData {
  const _PregnancyWeekData({required this.weekNumber, required this.trimester, this.fetalLength, this.fetalWeight, this.hcgRange, this.fetalHeartRateEstimate, this.fetalHeartRateRange, required this.fruitName, required this.fruitAssetPath, required this.fetalAssetPath, this.fetalStageLabel, required this.babyDevelopment, required this.maternalChanges, this.hcgInfo, this.fetalHeartRateInfo, this.fetalMovementInfo, this.contractionInfo, required  List<PregnancyInfoContent> tips}): _tips = tips;
  factory _PregnancyWeekData.fromJson(Map<String, dynamic> json) => _$PregnancyWeekDataFromJson(json);

@override final  int weekNumber;
@override final  Trimester trimester;
@override final  PregnancyMeasurement? fetalLength;
@override final  PregnancyMeasurement? fetalWeight;
@override final  PregnancyReferenceRange? hcgRange;
@override final  PregnancyReferenceValue? fetalHeartRateEstimate;
@override final  PregnancyReferenceRange? fetalHeartRateRange;
@override final  String fruitName;
@override final  String fruitAssetPath;
@override final  String fetalAssetPath;
/// Honest caption when one image covers a range, e.g. "Weeks 16–19".
@override final  String? fetalStageLabel;
@override final  PregnancyInfoContent babyDevelopment;
@override final  PregnancyInfoContent maternalChanges;
@override final  PregnancyInfoContent? hcgInfo;
@override final  PregnancyInfoContent? fetalHeartRateInfo;
@override final  PregnancyInfoContent? fetalMovementInfo;
@override final  PregnancyInfoContent? contractionInfo;
 final  List<PregnancyInfoContent> _tips;
@override List<PregnancyInfoContent> get tips {
  if (_tips is EqualUnmodifiableListView) return _tips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tips);
}


/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PregnancyWeekDataCopyWith<_PregnancyWeekData> get copyWith => __$PregnancyWeekDataCopyWithImpl<_PregnancyWeekData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PregnancyWeekDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PregnancyWeekData&&(identical(other.weekNumber, weekNumber) || other.weekNumber == weekNumber)&&(identical(other.trimester, trimester) || other.trimester == trimester)&&(identical(other.fetalLength, fetalLength) || other.fetalLength == fetalLength)&&(identical(other.fetalWeight, fetalWeight) || other.fetalWeight == fetalWeight)&&(identical(other.hcgRange, hcgRange) || other.hcgRange == hcgRange)&&(identical(other.fetalHeartRateEstimate, fetalHeartRateEstimate) || other.fetalHeartRateEstimate == fetalHeartRateEstimate)&&(identical(other.fetalHeartRateRange, fetalHeartRateRange) || other.fetalHeartRateRange == fetalHeartRateRange)&&(identical(other.fruitName, fruitName) || other.fruitName == fruitName)&&(identical(other.fruitAssetPath, fruitAssetPath) || other.fruitAssetPath == fruitAssetPath)&&(identical(other.fetalAssetPath, fetalAssetPath) || other.fetalAssetPath == fetalAssetPath)&&(identical(other.fetalStageLabel, fetalStageLabel) || other.fetalStageLabel == fetalStageLabel)&&(identical(other.babyDevelopment, babyDevelopment) || other.babyDevelopment == babyDevelopment)&&(identical(other.maternalChanges, maternalChanges) || other.maternalChanges == maternalChanges)&&(identical(other.hcgInfo, hcgInfo) || other.hcgInfo == hcgInfo)&&(identical(other.fetalHeartRateInfo, fetalHeartRateInfo) || other.fetalHeartRateInfo == fetalHeartRateInfo)&&(identical(other.fetalMovementInfo, fetalMovementInfo) || other.fetalMovementInfo == fetalMovementInfo)&&(identical(other.contractionInfo, contractionInfo) || other.contractionInfo == contractionInfo)&&const DeepCollectionEquality().equals(other.tips, _tips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weekNumber,trimester,fetalLength,fetalWeight,hcgRange,fetalHeartRateEstimate,fetalHeartRateRange,fruitName,fruitAssetPath,fetalAssetPath,fetalStageLabel,babyDevelopment,maternalChanges,hcgInfo,fetalHeartRateInfo,fetalMovementInfo,contractionInfo,const DeepCollectionEquality().hash(_tips));
}

@override
String toString() {
    return 'PregnancyWeekData(weekNumber: $weekNumber, trimester: $trimester, fetalLength: $fetalLength, fetalWeight: $fetalWeight, hcgRange: $hcgRange, fetalHeartRateEstimate: $fetalHeartRateEstimate, fetalHeartRateRange: $fetalHeartRateRange, fruitName: $fruitName, fruitAssetPath: $fruitAssetPath, fetalAssetPath: $fetalAssetPath, fetalStageLabel: $fetalStageLabel, babyDevelopment: $babyDevelopment, maternalChanges: $maternalChanges, hcgInfo: $hcgInfo, fetalHeartRateInfo: $fetalHeartRateInfo, fetalMovementInfo: $fetalMovementInfo, contractionInfo: $contractionInfo, tips: $tips)';
}


}

/// @nodoc
abstract mixin class _$PregnancyWeekDataCopyWith<$Res> implements $PregnancyWeekDataCopyWith<$Res> {
  factory _$PregnancyWeekDataCopyWith(_PregnancyWeekData value, $Res Function(_PregnancyWeekData) _then) = __$PregnancyWeekDataCopyWithImpl;
@override @useResult
$Res call({
 int weekNumber, Trimester trimester, PregnancyMeasurement? fetalLength, PregnancyMeasurement? fetalWeight, PregnancyReferenceRange? hcgRange, PregnancyReferenceValue? fetalHeartRateEstimate, PregnancyReferenceRange? fetalHeartRateRange, String fruitName, String fruitAssetPath, String fetalAssetPath, String? fetalStageLabel, PregnancyInfoContent babyDevelopment, PregnancyInfoContent maternalChanges, PregnancyInfoContent? hcgInfo, PregnancyInfoContent? fetalHeartRateInfo, PregnancyInfoContent? fetalMovementInfo, PregnancyInfoContent? contractionInfo, List<PregnancyInfoContent> tips
});


@override $PregnancyMeasurementCopyWith<$Res>? get fetalLength;@override $PregnancyMeasurementCopyWith<$Res>? get fetalWeight;@override $PregnancyReferenceRangeCopyWith<$Res>? get hcgRange;@override $PregnancyReferenceValueCopyWith<$Res>? get fetalHeartRateEstimate;@override $PregnancyReferenceRangeCopyWith<$Res>? get fetalHeartRateRange;@override $PregnancyInfoContentCopyWith<$Res> get babyDevelopment;@override $PregnancyInfoContentCopyWith<$Res> get maternalChanges;@override $PregnancyInfoContentCopyWith<$Res>? get hcgInfo;@override $PregnancyInfoContentCopyWith<$Res>? get fetalHeartRateInfo;@override $PregnancyInfoContentCopyWith<$Res>? get fetalMovementInfo;@override $PregnancyInfoContentCopyWith<$Res>? get contractionInfo;

}
/// @nodoc
class __$PregnancyWeekDataCopyWithImpl<$Res>
    implements _$PregnancyWeekDataCopyWith<$Res> {
  __$PregnancyWeekDataCopyWithImpl(this._self, this._then);

  final _PregnancyWeekData _self;
  final $Res Function(_PregnancyWeekData) _then;

/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weekNumber = null,Object? trimester = null,Object? fetalLength = freezed,Object? fetalWeight = freezed,Object? hcgRange = freezed,Object? fetalHeartRateEstimate = freezed,Object? fetalHeartRateRange = freezed,Object? fruitName = null,Object? fruitAssetPath = null,Object? fetalAssetPath = null,Object? fetalStageLabel = freezed,Object? babyDevelopment = null,Object? maternalChanges = null,Object? hcgInfo = freezed,Object? fetalHeartRateInfo = freezed,Object? fetalMovementInfo = freezed,Object? contractionInfo = freezed,Object? tips = null,}) {
  return _then(_PregnancyWeekData(
weekNumber: null == weekNumber ? _self.weekNumber : weekNumber // ignore: cast_nullable_to_non_nullable
as int,trimester: null == trimester ? _self.trimester : trimester // ignore: cast_nullable_to_non_nullable
as Trimester,fetalLength: freezed == fetalLength ? _self.fetalLength : fetalLength // ignore: cast_nullable_to_non_nullable
as PregnancyMeasurement?,fetalWeight: freezed == fetalWeight ? _self.fetalWeight : fetalWeight // ignore: cast_nullable_to_non_nullable
as PregnancyMeasurement?,hcgRange: freezed == hcgRange ? _self.hcgRange : hcgRange // ignore: cast_nullable_to_non_nullable
as PregnancyReferenceRange?,fetalHeartRateEstimate: freezed == fetalHeartRateEstimate ? _self.fetalHeartRateEstimate : fetalHeartRateEstimate // ignore: cast_nullable_to_non_nullable
as PregnancyReferenceValue?,fetalHeartRateRange: freezed == fetalHeartRateRange ? _self.fetalHeartRateRange : fetalHeartRateRange // ignore: cast_nullable_to_non_nullable
as PregnancyReferenceRange?,fruitName: null == fruitName ? _self.fruitName : fruitName // ignore: cast_nullable_to_non_nullable
as String,fruitAssetPath: null == fruitAssetPath ? _self.fruitAssetPath : fruitAssetPath // ignore: cast_nullable_to_non_nullable
as String,fetalAssetPath: null == fetalAssetPath ? _self.fetalAssetPath : fetalAssetPath // ignore: cast_nullable_to_non_nullable
as String,fetalStageLabel: freezed == fetalStageLabel ? _self.fetalStageLabel : fetalStageLabel // ignore: cast_nullable_to_non_nullable
as String?,babyDevelopment: null == babyDevelopment ? _self.babyDevelopment : babyDevelopment // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent,maternalChanges: null == maternalChanges ? _self.maternalChanges : maternalChanges // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent,hcgInfo: freezed == hcgInfo ? _self.hcgInfo : hcgInfo // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent?,fetalHeartRateInfo: freezed == fetalHeartRateInfo ? _self.fetalHeartRateInfo : fetalHeartRateInfo // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent?,fetalMovementInfo: freezed == fetalMovementInfo ? _self.fetalMovementInfo : fetalMovementInfo // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent?,contractionInfo: freezed == contractionInfo ? _self.contractionInfo : contractionInfo // ignore: cast_nullable_to_non_nullable
as PregnancyInfoContent?,tips: null == tips ? _self._tips : tips // ignore: cast_nullable_to_non_nullable
as List<PregnancyInfoContent>,
  ));
}

/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyMeasurementCopyWith<$Res>? get fetalLength {
    if (_self.fetalLength == null) {
    return null;
  }

  return $PregnancyMeasurementCopyWith<$Res>(_self.fetalLength!, (value) {
    return _then(_self.copyWith(fetalLength: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyMeasurementCopyWith<$Res>? get fetalWeight {
    if (_self.fetalWeight == null) {
    return null;
  }

  return $PregnancyMeasurementCopyWith<$Res>(_self.fetalWeight!, (value) {
    return _then(_self.copyWith(fetalWeight: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyReferenceRangeCopyWith<$Res>? get hcgRange {
    if (_self.hcgRange == null) {
    return null;
  }

  return $PregnancyReferenceRangeCopyWith<$Res>(_self.hcgRange!, (value) {
    return _then(_self.copyWith(hcgRange: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyReferenceValueCopyWith<$Res>? get fetalHeartRateEstimate {
    if (_self.fetalHeartRateEstimate == null) {
    return null;
  }

  return $PregnancyReferenceValueCopyWith<$Res>(_self.fetalHeartRateEstimate!, (value) {
    return _then(_self.copyWith(fetalHeartRateEstimate: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyReferenceRangeCopyWith<$Res>? get fetalHeartRateRange {
    if (_self.fetalHeartRateRange == null) {
    return null;
  }

  return $PregnancyReferenceRangeCopyWith<$Res>(_self.fetalHeartRateRange!, (value) {
    return _then(_self.copyWith(fetalHeartRateRange: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res> get babyDevelopment {
  
  return $PregnancyInfoContentCopyWith<$Res>(_self.babyDevelopment, (value) {
    return _then(_self.copyWith(babyDevelopment: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res> get maternalChanges {
  
  return $PregnancyInfoContentCopyWith<$Res>(_self.maternalChanges, (value) {
    return _then(_self.copyWith(maternalChanges: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res>? get hcgInfo {
    if (_self.hcgInfo == null) {
    return null;
  }

  return $PregnancyInfoContentCopyWith<$Res>(_self.hcgInfo!, (value) {
    return _then(_self.copyWith(hcgInfo: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res>? get fetalHeartRateInfo {
    if (_self.fetalHeartRateInfo == null) {
    return null;
  }

  return $PregnancyInfoContentCopyWith<$Res>(_self.fetalHeartRateInfo!, (value) {
    return _then(_self.copyWith(fetalHeartRateInfo: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res>? get fetalMovementInfo {
    if (_self.fetalMovementInfo == null) {
    return null;
  }

  return $PregnancyInfoContentCopyWith<$Res>(_self.fetalMovementInfo!, (value) {
    return _then(_self.copyWith(fetalMovementInfo: value));
  });
}/// Create a copy of PregnancyWeekData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<$Res>? get contractionInfo {
    if (_self.contractionInfo == null) {
    return null;
  }

  return $PregnancyInfoContentCopyWith<$Res>(_self.contractionInfo!, (value) {
    return _then(_self.copyWith(contractionInfo: value));
  });
}
}

// dart format on
