// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phr_attachment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhrAttachment {

 String get id; String get recordId; String get fileName; String get localPath; String get mimeType; int get sizeBytes; DateTime get createdAt;
/// Create a copy of PhrAttachment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhrAttachmentCopyWith<PhrAttachment> get copyWith => _$PhrAttachmentCopyWithImpl<PhrAttachment>(this as PhrAttachment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PhrAttachment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhrAttachment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.recordId, _this.recordId) || other.recordId == _this.recordId)&&(identical(other.fileName, _this.fileName) || other.fileName == _this.fileName)&&(identical(other.localPath, _this.localPath) || other.localPath == _this.localPath)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.sizeBytes, _this.sizeBytes) || other.sizeBytes == _this.sizeBytes)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as PhrAttachment;
  return Object.hash(runtimeType,_this.id,_this.recordId,_this.fileName,_this.localPath,_this.mimeType,_this.sizeBytes,_this.createdAt);
}

@override
String toString() {
  final _this = this as PhrAttachment;
  return 'PhrAttachment(id: ${_this.id}, recordId: ${_this.recordId}, fileName: ${_this.fileName}, localPath: ${_this.localPath}, mimeType: ${_this.mimeType}, sizeBytes: ${_this.sizeBytes}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $PhrAttachmentCopyWith<$Res>  {
  factory $PhrAttachmentCopyWith(PhrAttachment value, $Res Function(PhrAttachment) _then) = _$PhrAttachmentCopyWithImpl;
@useResult
$Res call({
 String id, String recordId, String fileName, String localPath, String mimeType, int sizeBytes, DateTime createdAt
});




}
/// @nodoc
class _$PhrAttachmentCopyWithImpl<$Res>
    implements $PhrAttachmentCopyWith<$Res> {
  _$PhrAttachmentCopyWithImpl(this._self, this._then);

  final PhrAttachment _self;
  final $Res Function(PhrAttachment) _then;

/// Create a copy of PhrAttachment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? recordId = null,Object? fileName = null,Object? localPath = null,Object? mimeType = null,Object? sizeBytes = null,Object? createdAt = null,}) {
  return _then(PhrAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,recordId: null == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,localPath: null == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PhrAttachment].
extension PhrAttachmentPatterns on PhrAttachment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhrAttachment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhrAttachment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhrAttachment value)  $default,){
final _that = this;
switch (_that) {
case _PhrAttachment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhrAttachment value)?  $default,){
final _that = this;
switch (_that) {
case _PhrAttachment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String recordId,  String fileName,  String localPath,  String mimeType,  int sizeBytes,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhrAttachment() when $default != null:
return $default(_that.id,_that.recordId,_that.fileName,_that.localPath,_that.mimeType,_that.sizeBytes,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String recordId,  String fileName,  String localPath,  String mimeType,  int sizeBytes,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _PhrAttachment():
return $default(_that.id,_that.recordId,_that.fileName,_that.localPath,_that.mimeType,_that.sizeBytes,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String recordId,  String fileName,  String localPath,  String mimeType,  int sizeBytes,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PhrAttachment() when $default != null:
return $default(_that.id,_that.recordId,_that.fileName,_that.localPath,_that.mimeType,_that.sizeBytes,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _PhrAttachment implements PhrAttachment {
  const _PhrAttachment({required this.id, required this.recordId, required this.fileName, required this.localPath, required this.mimeType, required this.sizeBytes, required this.createdAt});
  

@override final  String id;
@override final  String recordId;
@override final  String fileName;
@override final  String localPath;
@override final  String mimeType;
@override final  int sizeBytes;
@override final  DateTime createdAt;

/// Create a copy of PhrAttachment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhrAttachmentCopyWith<_PhrAttachment> get copyWith => __$PhrAttachmentCopyWithImpl<_PhrAttachment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhrAttachment&&(identical(other.id, id) || other.id == id)&&(identical(other.recordId, recordId) || other.recordId == recordId)&&(identical(other.fileName, fileName) || other.fileName == fileName)&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.sizeBytes, sizeBytes) || other.sizeBytes == sizeBytes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,recordId,fileName,localPath,mimeType,sizeBytes,createdAt);
}

@override
String toString() {
    return 'PhrAttachment(id: $id, recordId: $recordId, fileName: $fileName, localPath: $localPath, mimeType: $mimeType, sizeBytes: $sizeBytes, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PhrAttachmentCopyWith<$Res> implements $PhrAttachmentCopyWith<$Res> {
  factory _$PhrAttachmentCopyWith(_PhrAttachment value, $Res Function(_PhrAttachment) _then) = __$PhrAttachmentCopyWithImpl;
@override @useResult
$Res call({
 String id, String recordId, String fileName, String localPath, String mimeType, int sizeBytes, DateTime createdAt
});




}
/// @nodoc
class __$PhrAttachmentCopyWithImpl<$Res>
    implements _$PhrAttachmentCopyWith<$Res> {
  __$PhrAttachmentCopyWithImpl(this._self, this._then);

  final _PhrAttachment _self;
  final $Res Function(_PhrAttachment) _then;

/// Create a copy of PhrAttachment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? recordId = null,Object? fileName = null,Object? localPath = null,Object? mimeType = null,Object? sizeBytes = null,Object? createdAt = null,}) {
  return _then(_PhrAttachment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,recordId: null == recordId ? _self.recordId : recordId // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,localPath: null == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,sizeBytes: null == sizeBytes ? _self.sizeBytes : sizeBytes // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
