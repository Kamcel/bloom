// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contraction_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContractionSession {

 String get id; DateTime get startedAt; DateTime? get endedAt; ContractionSessionStatus get status; List<Contraction> get contractions;
/// Create a copy of ContractionSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContractionSessionCopyWith<ContractionSession> get copyWith => _$ContractionSessionCopyWithImpl<ContractionSession>(this as ContractionSession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ContractionSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContractionSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&(identical(other.endedAt, _this.endedAt) || other.endedAt == _this.endedAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.contractions, _this.contractions));
}


@override
int get hashCode {
  final _this = this as ContractionSession;
  return Object.hash(runtimeType,_this.id,_this.startedAt,_this.endedAt,_this.status,const DeepCollectionEquality().hash(_this.contractions));
}

@override
String toString() {
  final _this = this as ContractionSession;
  return 'ContractionSession(id: ${_this.id}, startedAt: ${_this.startedAt}, endedAt: ${_this.endedAt}, status: ${_this.status}, contractions: ${_this.contractions})';
}


}

/// @nodoc
abstract mixin class $ContractionSessionCopyWith<$Res>  {
  factory $ContractionSessionCopyWith(ContractionSession value, $Res Function(ContractionSession) _then) = _$ContractionSessionCopyWithImpl;
@useResult
$Res call({
 String id, DateTime startedAt, DateTime? endedAt, ContractionSessionStatus status, List<Contraction> contractions
});




}
/// @nodoc
class _$ContractionSessionCopyWithImpl<$Res>
    implements $ContractionSessionCopyWith<$Res> {
  _$ContractionSessionCopyWithImpl(this._self, this._then);

  final ContractionSession _self;
  final $Res Function(ContractionSession) _then;

/// Create a copy of ContractionSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startedAt = null,Object? endedAt = freezed,Object? status = null,Object? contractions = null,}) {
  return _then(ContractionSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ContractionSessionStatus,contractions: null == contractions ? _self.contractions : contractions // ignore: cast_nullable_to_non_nullable
as List<Contraction>,
  ));
}

}


/// Adds pattern-matching-related methods to [ContractionSession].
extension ContractionSessionPatterns on ContractionSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContractionSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContractionSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContractionSession value)  $default,){
final _that = this;
switch (_that) {
case _ContractionSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContractionSession value)?  $default,){
final _that = this;
switch (_that) {
case _ContractionSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime startedAt,  DateTime? endedAt,  ContractionSessionStatus status,  List<Contraction> contractions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContractionSession() when $default != null:
return $default(_that.id,_that.startedAt,_that.endedAt,_that.status,_that.contractions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime startedAt,  DateTime? endedAt,  ContractionSessionStatus status,  List<Contraction> contractions)  $default,) {final _that = this;
switch (_that) {
case _ContractionSession():
return $default(_that.id,_that.startedAt,_that.endedAt,_that.status,_that.contractions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime startedAt,  DateTime? endedAt,  ContractionSessionStatus status,  List<Contraction> contractions)?  $default,) {final _that = this;
switch (_that) {
case _ContractionSession() when $default != null:
return $default(_that.id,_that.startedAt,_that.endedAt,_that.status,_that.contractions);case _:
  return null;

}
}

}

/// @nodoc


class _ContractionSession extends ContractionSession {
  const _ContractionSession({required this.id, required this.startedAt, this.endedAt, this.status = ContractionSessionStatus.active,  List<Contraction> contractions = const []}): _contractions = contractions,super._();
  

@override final  String id;
@override final  DateTime startedAt;
@override final  DateTime? endedAt;
@override@JsonKey() final  ContractionSessionStatus status;
 final  List<Contraction> _contractions;
@override@JsonKey() List<Contraction> get contractions {
  if (_contractions is EqualUnmodifiableListView) return _contractions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contractions);
}


/// Create a copy of ContractionSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContractionSessionCopyWith<_ContractionSession> get copyWith => __$ContractionSessionCopyWithImpl<_ContractionSession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContractionSession&&(identical(other.id, id) || other.id == id)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.contractions, _contractions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,startedAt,endedAt,status,const DeepCollectionEquality().hash(_contractions));
}

@override
String toString() {
    return 'ContractionSession(id: $id, startedAt: $startedAt, endedAt: $endedAt, status: $status, contractions: $contractions)';
}


}

/// @nodoc
abstract mixin class _$ContractionSessionCopyWith<$Res> implements $ContractionSessionCopyWith<$Res> {
  factory _$ContractionSessionCopyWith(_ContractionSession value, $Res Function(_ContractionSession) _then) = __$ContractionSessionCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime startedAt, DateTime? endedAt, ContractionSessionStatus status, List<Contraction> contractions
});




}
/// @nodoc
class __$ContractionSessionCopyWithImpl<$Res>
    implements _$ContractionSessionCopyWith<$Res> {
  __$ContractionSessionCopyWithImpl(this._self, this._then);

  final _ContractionSession _self;
  final $Res Function(_ContractionSession) _then;

/// Create a copy of ContractionSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startedAt = null,Object? endedAt = freezed,Object? status = null,Object? contractions = null,}) {
  return _then(_ContractionSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ContractionSessionStatus,contractions: null == contractions ? _self._contractions : contractions // ignore: cast_nullable_to_non_nullable
as List<Contraction>,
  ));
}


}

// dart format on
