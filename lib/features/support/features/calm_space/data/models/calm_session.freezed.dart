// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calm_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalmSession {

 String get id; CalmPracticeId get practiceId; DateTime get startedAt; DateTime get completedAt;
/// Create a copy of CalmSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalmSessionCopyWith<CalmSession> get copyWith => _$CalmSessionCopyWithImpl<CalmSession>(this as CalmSession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalmSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalmSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.practiceId, _this.practiceId) || other.practiceId == _this.practiceId)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt));
}


@override
int get hashCode {
  final _this = this as CalmSession;
  return Object.hash(runtimeType,_this.id,_this.practiceId,_this.startedAt,_this.completedAt);
}

@override
String toString() {
  final _this = this as CalmSession;
  return 'CalmSession(id: ${_this.id}, practiceId: ${_this.practiceId}, startedAt: ${_this.startedAt}, completedAt: ${_this.completedAt})';
}


}

/// @nodoc
abstract mixin class $CalmSessionCopyWith<$Res>  {
  factory $CalmSessionCopyWith(CalmSession value, $Res Function(CalmSession) _then) = _$CalmSessionCopyWithImpl;
@useResult
$Res call({
 String id, CalmPracticeId practiceId, DateTime startedAt, DateTime completedAt
});




}
/// @nodoc
class _$CalmSessionCopyWithImpl<$Res>
    implements $CalmSessionCopyWith<$Res> {
  _$CalmSessionCopyWithImpl(this._self, this._then);

  final CalmSession _self;
  final $Res Function(CalmSession) _then;

/// Create a copy of CalmSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? practiceId = null,Object? startedAt = null,Object? completedAt = null,}) {
  return _then(CalmSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,practiceId: null == practiceId ? _self.practiceId : practiceId // ignore: cast_nullable_to_non_nullable
as CalmPracticeId,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: null == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CalmSession].
extension CalmSessionPatterns on CalmSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalmSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalmSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalmSession value)  $default,){
final _that = this;
switch (_that) {
case _CalmSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalmSession value)?  $default,){
final _that = this;
switch (_that) {
case _CalmSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  CalmPracticeId practiceId,  DateTime startedAt,  DateTime completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalmSession() when $default != null:
return $default(_that.id,_that.practiceId,_that.startedAt,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  CalmPracticeId practiceId,  DateTime startedAt,  DateTime completedAt)  $default,) {final _that = this;
switch (_that) {
case _CalmSession():
return $default(_that.id,_that.practiceId,_that.startedAt,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  CalmPracticeId practiceId,  DateTime startedAt,  DateTime completedAt)?  $default,) {final _that = this;
switch (_that) {
case _CalmSession() when $default != null:
return $default(_that.id,_that.practiceId,_that.startedAt,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc


class _CalmSession extends CalmSession {
  const _CalmSession({required this.id, required this.practiceId, required this.startedAt, required this.completedAt}): super._();
  

@override final  String id;
@override final  CalmPracticeId practiceId;
@override final  DateTime startedAt;
@override final  DateTime completedAt;

/// Create a copy of CalmSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalmSessionCopyWith<_CalmSession> get copyWith => __$CalmSessionCopyWithImpl<_CalmSession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalmSession&&(identical(other.id, id) || other.id == id)&&(identical(other.practiceId, practiceId) || other.practiceId == practiceId)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,practiceId,startedAt,completedAt);
}

@override
String toString() {
    return 'CalmSession(id: $id, practiceId: $practiceId, startedAt: $startedAt, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$CalmSessionCopyWith<$Res> implements $CalmSessionCopyWith<$Res> {
  factory _$CalmSessionCopyWith(_CalmSession value, $Res Function(_CalmSession) _then) = __$CalmSessionCopyWithImpl;
@override @useResult
$Res call({
 String id, CalmPracticeId practiceId, DateTime startedAt, DateTime completedAt
});




}
/// @nodoc
class __$CalmSessionCopyWithImpl<$Res>
    implements _$CalmSessionCopyWith<$Res> {
  __$CalmSessionCopyWithImpl(this._self, this._then);

  final _CalmSession _self;
  final $Res Function(_CalmSession) _then;

/// Create a copy of CalmSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? practiceId = null,Object? startedAt = null,Object? completedAt = null,}) {
  return _then(_CalmSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,practiceId: null == practiceId ? _self.practiceId : practiceId // ignore: cast_nullable_to_non_nullable
as CalmPracticeId,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: null == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
