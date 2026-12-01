// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pregnancy_measurement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PregnancyMeasurement {

 double get value; MeasurementUnit get unit;/// Set for lengths; null for weights.
 MeasurementMethod? get method; double? get imperialValue; MeasurementUnit? get imperialUnit; String? get note; MedicalSource get source;
/// Create a copy of PregnancyMeasurement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PregnancyMeasurementCopyWith<PregnancyMeasurement> get copyWith => _$PregnancyMeasurementCopyWithImpl<PregnancyMeasurement>(this as PregnancyMeasurement, _$identity);

  /// Serializes this PregnancyMeasurement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PregnancyMeasurement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PregnancyMeasurement&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.imperialValue, _this.imperialValue) || other.imperialValue == _this.imperialValue)&&(identical(other.imperialUnit, _this.imperialUnit) || other.imperialUnit == _this.imperialUnit)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.source, _this.source) || other.source == _this.source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PregnancyMeasurement;
  return Object.hash(runtimeType,_this.value,_this.unit,_this.method,_this.imperialValue,_this.imperialUnit,_this.note,_this.source);
}

@override
String toString() {
  final _this = this as PregnancyMeasurement;
  return 'PregnancyMeasurement(value: ${_this.value}, unit: ${_this.unit}, method: ${_this.method}, imperialValue: ${_this.imperialValue}, imperialUnit: ${_this.imperialUnit}, note: ${_this.note}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $PregnancyMeasurementCopyWith<$Res>  {
  factory $PregnancyMeasurementCopyWith(PregnancyMeasurement value, $Res Function(PregnancyMeasurement) _then) = _$PregnancyMeasurementCopyWithImpl;
@useResult
$Res call({
 double value, MeasurementUnit unit, MeasurementMethod? method, double? imperialValue, MeasurementUnit? imperialUnit, String? note, MedicalSource source
});


$MedicalSourceCopyWith<$Res> get source;

}
/// @nodoc
class _$PregnancyMeasurementCopyWithImpl<$Res>
    implements $PregnancyMeasurementCopyWith<$Res> {
  _$PregnancyMeasurementCopyWithImpl(this._self, this._then);

  final PregnancyMeasurement _self;
  final $Res Function(PregnancyMeasurement) _then;

/// Create a copy of PregnancyMeasurement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? unit = null,Object? method = freezed,Object? imperialValue = freezed,Object? imperialUnit = freezed,Object? note = freezed,Object? source = null,}) {
  return _then(PregnancyMeasurement(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as MeasurementUnit,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as MeasurementMethod?,imperialValue: freezed == imperialValue ? _self.imperialValue : imperialValue // ignore: cast_nullable_to_non_nullable
as double?,imperialUnit: freezed == imperialUnit ? _self.imperialUnit : imperialUnit // ignore: cast_nullable_to_non_nullable
as MeasurementUnit?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MedicalSource,
  ));
}
/// Create a copy of PregnancyMeasurement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedicalSourceCopyWith<$Res> get source {
  
  return $MedicalSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [PregnancyMeasurement].
extension PregnancyMeasurementPatterns on PregnancyMeasurement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PregnancyMeasurement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PregnancyMeasurement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PregnancyMeasurement value)  $default,){
final _that = this;
switch (_that) {
case _PregnancyMeasurement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PregnancyMeasurement value)?  $default,){
final _that = this;
switch (_that) {
case _PregnancyMeasurement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double value,  MeasurementUnit unit,  MeasurementMethod? method,  double? imperialValue,  MeasurementUnit? imperialUnit,  String? note,  MedicalSource source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PregnancyMeasurement() when $default != null:
return $default(_that.value,_that.unit,_that.method,_that.imperialValue,_that.imperialUnit,_that.note,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double value,  MeasurementUnit unit,  MeasurementMethod? method,  double? imperialValue,  MeasurementUnit? imperialUnit,  String? note,  MedicalSource source)  $default,) {final _that = this;
switch (_that) {
case _PregnancyMeasurement():
return $default(_that.value,_that.unit,_that.method,_that.imperialValue,_that.imperialUnit,_that.note,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double value,  MeasurementUnit unit,  MeasurementMethod? method,  double? imperialValue,  MeasurementUnit? imperialUnit,  String? note,  MedicalSource source)?  $default,) {final _that = this;
switch (_that) {
case _PregnancyMeasurement() when $default != null:
return $default(_that.value,_that.unit,_that.method,_that.imperialValue,_that.imperialUnit,_that.note,_that.source);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(checked: true, explicitToJson: true)
class _PregnancyMeasurement implements PregnancyMeasurement {
  const _PregnancyMeasurement({required this.value, required this.unit, this.method, this.imperialValue, this.imperialUnit, this.note, required this.source});
  factory _PregnancyMeasurement.fromJson(Map<String, dynamic> json) => _$PregnancyMeasurementFromJson(json);

@override final  double value;
@override final  MeasurementUnit unit;
/// Set for lengths; null for weights.
@override final  MeasurementMethod? method;
@override final  double? imperialValue;
@override final  MeasurementUnit? imperialUnit;
@override final  String? note;
@override final  MedicalSource source;

/// Create a copy of PregnancyMeasurement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PregnancyMeasurementCopyWith<_PregnancyMeasurement> get copyWith => __$PregnancyMeasurementCopyWithImpl<_PregnancyMeasurement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PregnancyMeasurementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PregnancyMeasurement&&(identical(other.value, value) || other.value == value)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.method, method) || other.method == method)&&(identical(other.imperialValue, imperialValue) || other.imperialValue == imperialValue)&&(identical(other.imperialUnit, imperialUnit) || other.imperialUnit == imperialUnit)&&(identical(other.note, note) || other.note == note)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,value,unit,method,imperialValue,imperialUnit,note,source);
}

@override
String toString() {
    return 'PregnancyMeasurement(value: $value, unit: $unit, method: $method, imperialValue: $imperialValue, imperialUnit: $imperialUnit, note: $note, source: $source)';
}


}

/// @nodoc
abstract mixin class _$PregnancyMeasurementCopyWith<$Res> implements $PregnancyMeasurementCopyWith<$Res> {
  factory _$PregnancyMeasurementCopyWith(_PregnancyMeasurement value, $Res Function(_PregnancyMeasurement) _then) = __$PregnancyMeasurementCopyWithImpl;
@override @useResult
$Res call({
 double value, MeasurementUnit unit, MeasurementMethod? method, double? imperialValue, MeasurementUnit? imperialUnit, String? note, MedicalSource source
});


@override $MedicalSourceCopyWith<$Res> get source;

}
/// @nodoc
class __$PregnancyMeasurementCopyWithImpl<$Res>
    implements _$PregnancyMeasurementCopyWith<$Res> {
  __$PregnancyMeasurementCopyWithImpl(this._self, this._then);

  final _PregnancyMeasurement _self;
  final $Res Function(_PregnancyMeasurement) _then;

/// Create a copy of PregnancyMeasurement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? unit = null,Object? method = freezed,Object? imperialValue = freezed,Object? imperialUnit = freezed,Object? note = freezed,Object? source = null,}) {
  return _then(_PregnancyMeasurement(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as MeasurementUnit,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as MeasurementMethod?,imperialValue: freezed == imperialValue ? _self.imperialValue : imperialValue // ignore: cast_nullable_to_non_nullable
as double?,imperialUnit: freezed == imperialUnit ? _self.imperialUnit : imperialUnit // ignore: cast_nullable_to_non_nullable
as MeasurementUnit?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MedicalSource,
  ));
}

/// Create a copy of PregnancyMeasurement
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MedicalSourceCopyWith<$Res> get source {
  
  return $MedicalSourceCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

// dart format on
