// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'baby_movement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BabyMovement {

 String get id; String get sessionId; DateTime get recordedAt; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of BabyMovement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BabyMovementCopyWith<BabyMovement> get copyWith => _$BabyMovementCopyWithImpl<BabyMovement>(this as BabyMovement, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BabyMovement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BabyMovement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.recordedAt, _this.recordedAt) || other.recordedAt == _this.recordedAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as BabyMovement;
  return Object.hash(runtimeType,_this.id,_this.sessionId,_this.recordedAt,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as BabyMovement;
  return 'BabyMovement(id: ${_this.id}, sessionId: ${_this.sessionId}, recordedAt: ${_this.recordedAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $BabyMovementCopyWith<$Res>  {
  factory $BabyMovementCopyWith(BabyMovement value, $Res Function(BabyMovement) _then) = _$BabyMovementCopyWithImpl;
@useResult
$Res call({
 String id, String sessionId, DateTime recordedAt, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$BabyMovementCopyWithImpl<$Res>
    implements $BabyMovementCopyWith<$Res> {
  _$BabyMovementCopyWithImpl(this._self, this._then);

  final BabyMovement _self;
  final $Res Function(BabyMovement) _then;

/// Create a copy of BabyMovement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sessionId = null,Object? recordedAt = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(BabyMovement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,recordedAt: null == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BabyMovement].
extension BabyMovementPatterns on BabyMovement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BabyMovement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BabyMovement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BabyMovement value)  $default,){
final _that = this;
switch (_that) {
case _BabyMovement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BabyMovement value)?  $default,){
final _that = this;
switch (_that) {
case _BabyMovement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String sessionId,  DateTime recordedAt,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BabyMovement() when $default != null:
return $default(_that.id,_that.sessionId,_that.recordedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String sessionId,  DateTime recordedAt,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _BabyMovement():
return $default(_that.id,_that.sessionId,_that.recordedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String sessionId,  DateTime recordedAt,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _BabyMovement() when $default != null:
return $default(_that.id,_that.sessionId,_that.recordedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _BabyMovement implements BabyMovement {
  const _BabyMovement({required this.id, required this.sessionId, required this.recordedAt, required this.createdAt, required this.updatedAt});
  

@override final  String id;
@override final  String sessionId;
@override final  DateTime recordedAt;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of BabyMovement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BabyMovementCopyWith<_BabyMovement> get copyWith => __$BabyMovementCopyWithImpl<_BabyMovement>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BabyMovement&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.recordedAt, recordedAt) || other.recordedAt == recordedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,sessionId,recordedAt,createdAt,updatedAt);
}

@override
String toString() {
    return 'BabyMovement(id: $id, sessionId: $sessionId, recordedAt: $recordedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$BabyMovementCopyWith<$Res> implements $BabyMovementCopyWith<$Res> {
  factory _$BabyMovementCopyWith(_BabyMovement value, $Res Function(_BabyMovement) _then) = __$BabyMovementCopyWithImpl;
@override @useResult
$Res call({
 String id, String sessionId, DateTime recordedAt, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$BabyMovementCopyWithImpl<$Res>
    implements _$BabyMovementCopyWith<$Res> {
  __$BabyMovementCopyWithImpl(this._self, this._then);

  final _BabyMovement _self;
  final $Res Function(_BabyMovement) _then;

/// Create a copy of BabyMovement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sessionId = null,Object? recordedAt = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_BabyMovement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,recordedAt: null == recordedAt ? _self.recordedAt : recordedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
