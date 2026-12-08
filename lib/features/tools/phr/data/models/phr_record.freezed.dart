// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phr_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhrRecord {

 String get id; String get title; PhrRecordCategory get category; DateTime get recordDate; String? get description; List<PhrAttachment> get attachments; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of PhrRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhrRecordCopyWith<PhrRecord> get copyWith => _$PhrRecordCopyWithImpl<PhrRecord>(this as PhrRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PhrRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhrRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.recordDate, _this.recordDate) || other.recordDate == _this.recordDate)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.attachments, _this.attachments)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as PhrRecord;
  return Object.hash(runtimeType,_this.id,_this.title,_this.category,_this.recordDate,_this.description,const DeepCollectionEquality().hash(_this.attachments),_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as PhrRecord;
  return 'PhrRecord(id: ${_this.id}, title: ${_this.title}, category: ${_this.category}, recordDate: ${_this.recordDate}, description: ${_this.description}, attachments: ${_this.attachments}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $PhrRecordCopyWith<$Res>  {
  factory $PhrRecordCopyWith(PhrRecord value, $Res Function(PhrRecord) _then) = _$PhrRecordCopyWithImpl;
@useResult
$Res call({
 String id, String title, PhrRecordCategory category, DateTime recordDate, String? description, List<PhrAttachment> attachments, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$PhrRecordCopyWithImpl<$Res>
    implements $PhrRecordCopyWith<$Res> {
  _$PhrRecordCopyWithImpl(this._self, this._then);

  final PhrRecord _self;
  final $Res Function(PhrRecord) _then;

/// Create a copy of PhrRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? category = null,Object? recordDate = null,Object? description = freezed,Object? attachments = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(PhrRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as PhrRecordCategory,recordDate: null == recordDate ? _self.recordDate : recordDate // ignore: cast_nullable_to_non_nullable
as DateTime,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self.attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<PhrAttachment>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PhrRecord].
extension PhrRecordPatterns on PhrRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhrRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhrRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhrRecord value)  $default,){
final _that = this;
switch (_that) {
case _PhrRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhrRecord value)?  $default,){
final _that = this;
switch (_that) {
case _PhrRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  PhrRecordCategory category,  DateTime recordDate,  String? description,  List<PhrAttachment> attachments,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhrRecord() when $default != null:
return $default(_that.id,_that.title,_that.category,_that.recordDate,_that.description,_that.attachments,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  PhrRecordCategory category,  DateTime recordDate,  String? description,  List<PhrAttachment> attachments,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _PhrRecord():
return $default(_that.id,_that.title,_that.category,_that.recordDate,_that.description,_that.attachments,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  PhrRecordCategory category,  DateTime recordDate,  String? description,  List<PhrAttachment> attachments,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _PhrRecord() when $default != null:
return $default(_that.id,_that.title,_that.category,_that.recordDate,_that.description,_that.attachments,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _PhrRecord implements PhrRecord {
  const _PhrRecord({required this.id, required this.title, required this.category, required this.recordDate, this.description,  List<PhrAttachment> attachments = const [], required this.createdAt, required this.updatedAt}): _attachments = attachments;
  

@override final  String id;
@override final  String title;
@override final  PhrRecordCategory category;
@override final  DateTime recordDate;
@override final  String? description;
 final  List<PhrAttachment> _attachments;
@override@JsonKey() List<PhrAttachment> get attachments {
  if (_attachments is EqualUnmodifiableListView) return _attachments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_attachments);
}

@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of PhrRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhrRecordCopyWith<_PhrRecord> get copyWith => __$PhrRecordCopyWithImpl<_PhrRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhrRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.category, category) || other.category == category)&&(identical(other.recordDate, recordDate) || other.recordDate == recordDate)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.attachments, _attachments)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,category,recordDate,description,const DeepCollectionEquality().hash(_attachments),createdAt,updatedAt);
}

@override
String toString() {
    return 'PhrRecord(id: $id, title: $title, category: $category, recordDate: $recordDate, description: $description, attachments: $attachments, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PhrRecordCopyWith<$Res> implements $PhrRecordCopyWith<$Res> {
  factory _$PhrRecordCopyWith(_PhrRecord value, $Res Function(_PhrRecord) _then) = __$PhrRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, PhrRecordCategory category, DateTime recordDate, String? description, List<PhrAttachment> attachments, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$PhrRecordCopyWithImpl<$Res>
    implements _$PhrRecordCopyWith<$Res> {
  __$PhrRecordCopyWithImpl(this._self, this._then);

  final _PhrRecord _self;
  final $Res Function(_PhrRecord) _then;

/// Create a copy of PhrRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? category = null,Object? recordDate = null,Object? description = freezed,Object? attachments = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_PhrRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as PhrRecordCategory,recordDate: null == recordDate ? _self.recordDate : recordDate // ignore: cast_nullable_to_non_nullable
as DateTime,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,attachments: null == attachments ? _self._attachments : attachments // ignore: cast_nullable_to_non_nullable
as List<PhrAttachment>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
