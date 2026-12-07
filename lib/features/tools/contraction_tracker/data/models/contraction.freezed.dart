// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contraction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Contraction {

 String get id; String get sessionId; DateTime get startedAt; DateTime? get endedAt; ContractionIntensity? get intensity; String? get note; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of Contraction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContractionCopyWith<Contraction> get copyWith => _$ContractionCopyWithImpl<Contraction>(this as Contraction, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Contraction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contraction&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.intensity, _this.intensity) || other.intensity == _this.intensity)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as Contraction;
  return Object.hash(runtimeType,_this.id,_this.sessionId,_this.startedAt,_this.endedAt,_this.intensity,_this.note,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as Contraction;
  return 'Contraction(id: ${_this.id}, sessionId: ${_this.sessionId}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, intensity: ${_this.intensity}, note: ${_this.note}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ContractionCopyWith<$Res>  {
  factory $ContractionCopyWith(Contraction value, $Res Function(Contraction) _then) = _$ContractionCopyWithImpl;
@useResult
$Res call({
 String id, String sessionId, DateTime startedAt, DateTime? endedAt, ContractionIntensity? intensity, String? note, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$ContractionCopyWithImpl<$Res>
    implements $ContractionCopyWith<$Res> {
  _$ContractionCopyWithImpl(this._self, this._then);

  final Contraction _self;
  final $Res Function(Contraction) _then;

/// Create a copy of Contraction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sessionId = null,Object? startedAt = null,Object? endedAt = freezed,Object? intensity = freezed,Object? note = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(Contraction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,intensity: freezed == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as ContractionIntensity?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Contraction].
extension ContractionPatterns on Contraction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Contraction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Contraction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Contraction value)  $default,){
final _that = this;
switch (_that) {
case _Contraction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Contraction value)?  $default,){
final _that = this;
switch (_that) {
case _Contraction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String sessionId,  DateTime startedAt,  DateTime? endedAt,  ContractionIntensity? intensity,  String? note,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contraction() when $default != null:
return $default(_that.id,_that.sessionId,_that.startedAt,_that.endedAt,_that.intensity,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String sessionId,  DateTime startedAt,  DateTime? endedAt,  ContractionIntensity? intensity,  String? note,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Contraction():
return $default(_that.id,_that.sessionId,_that.startedAt,_that.endedAt,_that.intensity,_that.note,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String sessionId,  DateTime startedAt,  DateTime? endedAt,  ContractionIntensity? intensity,  String? note,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Contraction() when $default != null:
return $default(_that.id,_that.sessionId,_that.startedAt,_that.endedAt,_that.intensity,_that.note,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Contraction extends Contraction {
  const _Contraction({required this.id, required this.sessionId, required this.startedAt, this.endedAt, this.intensity, this.note, required this.createdAt, required this.updatedAt}): super._();
  

@override final  String id;
@override final  String sessionId;
@override final  DateTime startedAt;
@override final  DateTime? endedAt;
@override final  ContractionIntensity? intensity;
@override final  String? note;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of Contraction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContractionCopyWith<_Contraction> get copyWith => __$ContractionCopyWithImpl<_Contraction>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contraction&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,sessionId,startedAt,endedAt,intensity,note,createdAt,updatedAt);
}

@override
String toString() {
    return 'Contraction(id: $id, sessionId: $sessionId, startedAt: $startedAt, endedAt: $endedAt, intensity: $intensity, note: $note, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ContractionCopyWith<$Res> implements $ContractionCopyWith<$Res> {
  factory _$ContractionCopyWith(_Contraction value, $Res Function(_Contraction) _then) = __$ContractionCopyWithImpl;
@override @useResult
$Res call({
 String id, String sessionId, DateTime startedAt, DateTime? endedAt, ContractionIntensity? intensity, String? note, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$ContractionCopyWithImpl<$Res>
    implements _$ContractionCopyWith<$Res> {
  __$ContractionCopyWithImpl(this._self, this._then);

  final _Contraction _self;
  final $Res Function(_Contraction) _then;

/// Create a copy of Contraction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sessionId = null,Object? startedAt = null,Object? endedAt = freezed,Object? intensity = freezed,Object? note = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_Contraction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,intensity: freezed == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as ContractionIntensity?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
