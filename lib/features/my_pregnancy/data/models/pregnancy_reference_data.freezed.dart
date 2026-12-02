// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pregnancy_reference_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PregnancyReferenceRange {

 double get minValue; double get maxValue; String get unit; String? get referenceWeek; String? get note; MedicalSource get medicalSource;
/// Create a copy of PregnancyReferenceRange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PregnancyReferenceRangeCopyWith<PregnancyReferenceRange> get copyWith => _$PregnancyReferenceRangeCopyWithImpl<PregnancyReferenceRange>(this as PregnancyReferenceRange, _$identity);

  /// Serializes this PregnancyReferenceRange to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PregnancyReferenceRange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PregnancyReferenceRange&&(identical(other.minValue, _this.minValue) || other.minValue == _this.minValue)&&(identical(other.maxValue, _this.maxValue) || other.maxValue == _this.maxValue)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.referenceWeek, _this.referenceWeek) || other.referenceWeek == _this.referenceWeek)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.medicalSource, _this.medicalSource) || other.medicalSource == _this.medicalSource));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PregnancyReferenceRange;
  return Object.hash(runtimeType,_this.minValue,_this.maxValue,_this.unit,_this.referenceWeek,_this.note,_this.medicalSource);
}

@override
String toString() {
  final _this = this as PregnancyReferenceRange;
  return 'PregnancyReferenceRange(minValue: ${_this.minValue}, maxValue: ${_this.maxValue}, unit: ${_this.unit}, referenceWeek: ${_this.referenceWeek}, note: ${_this.note}, medicalSource: ${_this.medicalSource})';
}


}

/// @nodoc
abstract mixin class $PregnancyReferenceRangeCopyWith<$Res>  {
  factory $PregnancyReferenceRangeCopyWith(PregnancyReferenceRange value, $Res Function(PregnancyReferenceRange) _then) = _$PregnancyReferenceRangeCopyWithImpl;
@useResult
$Res call({
 double minValue, double maxValue, String unit, String? referenceWeek, String? note, MedicalSource medicalSource
});


$MedicalSourceCopyWith<$Res> get medicalSource;

}
/// @nodoc
class _$PregnancyReferenceRangeCopyWithImpl<$Res>
    implements $PregnancyReferenceRangeCopyWith<$Res> {
  _$PregnancyReferenceRangeCopyWithImpl(this._self, this._then);

  final PregnancyReferenceRange _self;
  final $Res Function(PregnancyReferenceRange) _then;

/// Create a copy of PregnancyReferenceRange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minValue = null,Object? maxValue = null,Object? unit = null,Object? referenceWeek = freezed,Object? note = freezed,Object? medicalSource = null,}) {
  return _then(PregnancyReferenceRange(
minValue: null == minValue ? _self.minValue : minValue // ignore: cast_nullable_to_non_nullable
as double,maxValue: null == maxValue ? _self.maxValue : maxValue // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,referenceWeek: freezed == referenceWeek ? _self.referenceWeek : referenceWeek // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,medicalSource: null == medicalSource ? _self.medicalSource : medicalSource // ignore: cast_nullable_to_non_nullable
as MedicalSource,
  ));
}
/// Create a copy of PregnancyReferenceRange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedicalSourceCopyWith<$Res> get medicalSource {
  
  return $MedicalSourceCopyWith<$Res>(_self.medicalSource, (value) {
    return _then(_self.copyWith(medicalSource: value));
  });
}
}


/// Adds pattern-matching-related methods to [PregnancyReferenceRange].
extension PregnancyReferenceRangePatterns on PregnancyReferenceRange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PregnancyReferenceRange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PregnancyReferenceRange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PregnancyReferenceRange value)  $default,){
final _that = this;
switch (_that) {
case _PregnancyReferenceRange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PregnancyReferenceRange value)?  $default,){
final _that = this;
switch (_that) {
case _PregnancyReferenceRange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double minValue,  double maxValue,  String unit,  String? referenceWeek,  String? note,  MedicalSource medicalSource)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PregnancyReferenceRange() when $default != null:
return $default(_that.minValue,_that.maxValue,_that.unit,_that.referenceWeek,_that.note,_that.medicalSource);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double minValue,  double maxValue,  String unit,  String? referenceWeek,  String? note,  MedicalSource medicalSource)  $default,) {final _that = this;
switch (_that) {
case _PregnancyReferenceRange():
return $default(_that.minValue,_that.maxValue,_that.unit,_that.referenceWeek,_that.note,_that.medicalSource);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double minValue,  double maxValue,  String unit,  String? referenceWeek,  String? note,  MedicalSource medicalSource)?  $default,) {final _that = this;
switch (_that) {
case _PregnancyReferenceRange() when $default != null:
return $default(_that.minValue,_that.maxValue,_that.unit,_that.referenceWeek,_that.note,_that.medicalSource);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _PregnancyReferenceRange implements PregnancyReferenceRange {
  const _PregnancyReferenceRange({required this.minValue, required this.maxValue, required this.unit, this.referenceWeek, this.note, required this.medicalSource});
  factory _PregnancyReferenceRange.fromJson(Map<String, dynamic> json) => _$PregnancyReferenceRangeFromJson(json);

@override final  double minValue;
@override final  double maxValue;
@override final  String unit;
@override final  String? referenceWeek;
@override final  String? note;
@override final  MedicalSource medicalSource;

/// Create a copy of PregnancyReferenceRange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PregnancyReferenceRangeCopyWith<_PregnancyReferenceRange> get copyWith => __$PregnancyReferenceRangeCopyWithImpl<_PregnancyReferenceRange>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PregnancyReferenceRangeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PregnancyReferenceRange&&(identical(other.minValue, minValue) || other.minValue == minValue)&&(identical(other.maxValue, maxValue) || other.maxValue == maxValue)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.referenceWeek, referenceWeek) || other.referenceWeek == referenceWeek)&&(identical(other.note, note) || other.note == note)&&(identical(other.medicalSource, medicalSource) || other.medicalSource == medicalSource));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,minValue,maxValue,unit,referenceWeek,note,medicalSource);
}

@override
String toString() {
    return 'PregnancyReferenceRange(minValue: $minValue, maxValue: $maxValue, unit: $unit, referenceWeek: $referenceWeek, note: $note, medicalSource: $medicalSource)';
}


}

/// @nodoc
abstract mixin class _$PregnancyReferenceRangeCopyWith<$Res> implements $PregnancyReferenceRangeCopyWith<$Res> {
  factory _$PregnancyReferenceRangeCopyWith(_PregnancyReferenceRange value, $Res Function(_PregnancyReferenceRange) _then) = __$PregnancyReferenceRangeCopyWithImpl;
@override @useResult
$Res call({
 double minValue, double maxValue, String unit, String? referenceWeek, String? note, MedicalSource medicalSource
});


@override $MedicalSourceCopyWith<$Res> get medicalSource;

}
/// @nodoc
class __$PregnancyReferenceRangeCopyWithImpl<$Res>
    implements _$PregnancyReferenceRangeCopyWith<$Res> {
  __$PregnancyReferenceRangeCopyWithImpl(this._self, this._then);

  final _PregnancyReferenceRange _self;
  final $Res Function(_PregnancyReferenceRange) _then;

/// Create a copy of PregnancyReferenceRange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minValue = null,Object? maxValue = null,Object? unit = null,Object? referenceWeek = freezed,Object? note = freezed,Object? medicalSource = null,}) {
  return _then(_PregnancyReferenceRange(
minValue: null == minValue ? _self.minValue : minValue // ignore: cast_nullable_to_non_nullable
as double,maxValue: null == maxValue ? _self.maxValue : maxValue // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,referenceWeek: freezed == referenceWeek ? _self.referenceWeek : referenceWeek // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,medicalSource: null == medicalSource ? _self.medicalSource : medicalSource // ignore: cast_nullable_to_non_nullable
as MedicalSource,
  ));
}

/// Create a copy of PregnancyReferenceRange
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedicalSourceCopyWith<$Res> get medicalSource {
  
  return $MedicalSourceCopyWith<$Res>(_self.medicalSource, (value) {
    return _then(_self.copyWith(medicalSource: value));
  });
}
}


/// @nodoc
mixin _$PregnancyReferenceValue {

 double get value; String get unit; String? get note; MedicalSource get medicalSource;
/// Create a copy of PregnancyReferenceValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PregnancyReferenceValueCopyWith<PregnancyReferenceValue> get copyWith => _$PregnancyReferenceValueCopyWithImpl<PregnancyReferenceValue>(this as PregnancyReferenceValue, _$identity);

  /// Serializes this PregnancyReferenceValue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PregnancyReferenceValue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PregnancyReferenceValue&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.medicalSource, _this.medicalSource) || other.medicalSource == _this.medicalSource));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PregnancyReferenceValue;
  return Object.hash(runtimeType,_this.value,_this.unit,_this.note,_this.medicalSource);
}

@override
String toString() {
  final _this = this as PregnancyReferenceValue;
  return 'PregnancyReferenceValue(value: ${_this.value}, unit: ${_this.unit}, note: ${_this.note}, medicalSource: ${_this.medicalSource})';
}


}

/// @nodoc
abstract mixin class $PregnancyReferenceValueCopyWith<$Res>  {
  factory $PregnancyReferenceValueCopyWith(PregnancyReferenceValue value, $Res Function(PregnancyReferenceValue) _then) = _$PregnancyReferenceValueCopyWithImpl;
@useResult
$Res call({
 double value, String unit, String? note, MedicalSource medicalSource
});


$MedicalSourceCopyWith<$Res> get medicalSource;

}
/// @nodoc
class _$PregnancyReferenceValueCopyWithImpl<$Res>
    implements $PregnancyReferenceValueCopyWith<$Res> {
  _$PregnancyReferenceValueCopyWithImpl(this._self, this._then);

  final PregnancyReferenceValue _self;
  final $Res Function(PregnancyReferenceValue) _then;

/// Create a copy of PregnancyReferenceValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? unit = null,Object? note = freezed,Object? medicalSource = null,}) {
  return _then(PregnancyReferenceValue(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,medicalSource: null == medicalSource ? _self.medicalSource : medicalSource // ignore: cast_nullable_to_non_nullable
as MedicalSource,
  ));
}
/// Create a copy of PregnancyReferenceValue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedicalSourceCopyWith<$Res> get medicalSource {
  
  return $MedicalSourceCopyWith<$Res>(_self.medicalSource, (value) {
    return _then(_self.copyWith(medicalSource: value));
  });
}
}


/// Adds pattern-matching-related methods to [PregnancyReferenceValue].
extension PregnancyReferenceValuePatterns on PregnancyReferenceValue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PregnancyReferenceValue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PregnancyReferenceValue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PregnancyReferenceValue value)  $default,){
final _that = this;
switch (_that) {
case _PregnancyReferenceValue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PregnancyReferenceValue value)?  $default,){
final _that = this;
switch (_that) {
case _PregnancyReferenceValue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double value,  String unit,  String? note,  MedicalSource medicalSource)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PregnancyReferenceValue() when $default != null:
return $default(_that.value,_that.unit,_that.note,_that.medicalSource);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double value,  String unit,  String? note,  MedicalSource medicalSource)  $default,) {final _that = this;
switch (_that) {
case _PregnancyReferenceValue():
return $default(_that.value,_that.unit,_that.note,_that.medicalSource);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double value,  String unit,  String? note,  MedicalSource medicalSource)?  $default,) {final _that = this;
switch (_that) {
case _PregnancyReferenceValue() when $default != null:
return $default(_that.value,_that.unit,_that.note,_that.medicalSource);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _PregnancyReferenceValue implements PregnancyReferenceValue {
  const _PregnancyReferenceValue({required this.value, required this.unit, this.note, required this.medicalSource});
  factory _PregnancyReferenceValue.fromJson(Map<String, dynamic> json) => _$PregnancyReferenceValueFromJson(json);

@override final  double value;
@override final  String unit;
@override final  String? note;
@override final  MedicalSource medicalSource;

/// Create a copy of PregnancyReferenceValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PregnancyReferenceValueCopyWith<_PregnancyReferenceValue> get copyWith => __$PregnancyReferenceValueCopyWithImpl<_PregnancyReferenceValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PregnancyReferenceValueToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PregnancyReferenceValue&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.note, note) || other.note == note)&&(identical(other.medicalSource, medicalSource) || other.medicalSource == medicalSource));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,value,unit,note,medicalSource);
}

@override
String toString() {
    return 'PregnancyReferenceValue(value: $value, unit: $unit, note: $note, medicalSource: $medicalSource)';
}


}

/// @nodoc
abstract mixin class _$PregnancyReferenceValueCopyWith<$Res> implements $PregnancyReferenceValueCopyWith<$Res> {
  factory _$PregnancyReferenceValueCopyWith(_PregnancyReferenceValue value, $Res Function(_PregnancyReferenceValue) _then) = __$PregnancyReferenceValueCopyWithImpl;
@override @useResult
$Res call({
 double value, String unit, String? note, MedicalSource medicalSource
});


@override $MedicalSourceCopyWith<$Res> get medicalSource;

}
/// @nodoc
class __$PregnancyReferenceValueCopyWithImpl<$Res>
    implements _$PregnancyReferenceValueCopyWith<$Res> {
  __$PregnancyReferenceValueCopyWithImpl(this._self, this._then);

  final _PregnancyReferenceValue _self;
  final $Res Function(_PregnancyReferenceValue) _then;

/// Create a copy of PregnancyReferenceValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? unit = null,Object? note = freezed,Object? medicalSource = null,}) {
  return _then(_PregnancyReferenceValue(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,medicalSource: null == medicalSource ? _self.medicalSource : medicalSource // ignore: cast_nullable_to_non_nullable
as MedicalSource,
  ));
}

/// Create a copy of PregnancyReferenceValue
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedicalSourceCopyWith<$Res> get medicalSource {
  
  return $MedicalSourceCopyWith<$Res>(_self.medicalSource, (value) {
    return _then(_self.copyWith(medicalSource: value));
  });
}
}

// dart format on
