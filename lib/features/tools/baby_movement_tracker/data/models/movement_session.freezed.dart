// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movement_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MovementSession {

 String get id; DateTime get startedAt; DateTime? get endedAt; MovementSessionStatus get status; List<BabyMovement> get movements; String? get notes; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of MovementSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovementSessionCopyWith<MovementSession> get copyWith => _$MovementSessionCopyWithImpl<MovementSession>(this as MovementSession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MovementSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MovementSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.movements, _this.movements)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as MovementSession;
  return Object.hash(runtimeType,_this.id,_this.startedAt,_this.endedAt,_this.status,const DeepCollectionEquality().hash(_this.movements),_this.notes,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as MovementSession;
  return 'MovementSession(id: ${_this.id}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, status: ${_this.status}, movements: ${_this.movements}, notes: ${_this.notes}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $MovementSessionCopyWith<$Res>  {
  factory $MovementSessionCopyWith(MovementSession value, $Res Function(MovementSession) _then) = _$MovementSessionCopyWithImpl;
@useResult
$Res call({
 String id, DateTime startedAt, DateTime? endedAt, MovementSessionStatus status, List<BabyMovement> movements, String? notes, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$MovementSessionCopyWithImpl<$Res>
    implements $MovementSessionCopyWith<$Res> {
  _$MovementSessionCopyWithImpl(this._self, this._then);

  final MovementSession _self;
  final $Res Function(MovementSession) _then;

/// Create a copy of MovementSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startedAt = null,Object? endedAt = freezed,Object? status = null,Object? movements = null,Object? notes = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(MovementSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MovementSessionStatus,movements: null == movements ? _self.movements : movements // ignore: cast_nullable_to_non_nullable
as List<BabyMovement>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MovementSession].
extension MovementSessionPatterns on MovementSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MovementSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MovementSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MovementSession value)  $default,){
final _that = this;
switch (_that) {
case _MovementSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MovementSession value)?  $default,){
final _that = this;
switch (_that) {
case _MovementSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime startedAt,  DateTime? endedAt,  MovementSessionStatus status,  List<BabyMovement> movements,  String? notes,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MovementSession() when $default != null:
return $default(_that.id,_that.startedAt,_that.endedAt,_that.status,_that.movements,_that.notes,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime startedAt,  DateTime? endedAt,  MovementSessionStatus status,  List<BabyMovement> movements,  String? notes,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MovementSession():
return $default(_that.id,_that.startedAt,_that.endedAt,_that.status,_that.movements,_that.notes,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime startedAt,  DateTime? endedAt,  MovementSessionStatus status,  List<BabyMovement> movements,  String? notes,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MovementSession() when $default != null:
return $default(_that.id,_that.startedAt,_that.endedAt,_that.status,_that.movements,_that.notes,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _MovementSession extends MovementSession {
  const _MovementSession({required this.id, required this.startedAt, this.endedAt, this.status = MovementSessionStatus.active,  List<BabyMovement> movements = const [], this.notes, required this.createdAt, required this.updatedAt}): _movements = movements,super._();
  

@override final  String id;
@override final  DateTime startedAt;
@override final  DateTime? endedAt;
@override@JsonKey() final  MovementSessionStatus status;
 final  List<BabyMovement> _movements;
@override@JsonKey() List<BabyMovement> get movements {
  if (_movements is EqualUnmodifiableListView) return _movements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_movements);
}

@override final  String? notes;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of MovementSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MovementSessionCopyWith<_MovementSession> get copyWith => __$MovementSessionCopyWithImpl<_MovementSession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MovementSession&&(identical(other.id, id) || other.id == id)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.movements, _movements)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,startedAt,endedAt,status,const DeepCollectionEquality().hash(_movements),notes,createdAt,updatedAt);
}

@override
String toString() {
    return 'MovementSession(id: $id, startedAt: $startedAt, endedAt: $endedAt, status: $status, movements: $movements, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MovementSessionCopyWith<$Res> implements $MovementSessionCopyWith<$Res> {
  factory _$MovementSessionCopyWith(_MovementSession value, $Res Function(_MovementSession) _then) = __$MovementSessionCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime startedAt, DateTime? endedAt, MovementSessionStatus status, List<BabyMovement> movements, String? notes, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$MovementSessionCopyWithImpl<$Res>
    implements _$MovementSessionCopyWith<$Res> {
  __$MovementSessionCopyWithImpl(this._self, this._then);

  final _MovementSession _self;
  final $Res Function(_MovementSession) _then;

/// Create a copy of MovementSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startedAt = null,Object? endedAt = freezed,Object? status = null,Object? movements = null,Object? notes = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_MovementSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as MovementSessionStatus,movements: null == movements ? _self._movements : movements // ignore: cast_nullable_to_non_nullable
as List<BabyMovement>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
