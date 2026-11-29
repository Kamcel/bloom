// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'medical_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MedicalSource {

 String get name; String get url;/// Organisation or publication, e.g. the publishing body.
 String? get publisher; DateTime? get publishedDate;
/// Create a copy of MedicalSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedicalSourceCopyWith<MedicalSource> get copyWith => _$MedicalSourceCopyWithImpl<MedicalSource>(this as MedicalSource, _$identity);

  /// Serializes this MedicalSource to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MedicalSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MedicalSource&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.publisher, _this.publisher) || other.publisher == _this.publisher)&&(identical(other.publishedDate, _this.publishedDate) || other.publishedDate == _this.publishedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MedicalSource;
  return Object.hash(runtimeType,_this.name,_this.url,_this.publisher,_this.publishedDate);
}

@override
String toString() {
  final _this = this as MedicalSource;
  return 'MedicalSource(name: ${_this.name}, url: ${_this.url}, publisher: ${_this.publisher}, publishedDate: ${_this.publishedDate})';
}


}

/// @nodoc
abstract mixin class $MedicalSourceCopyWith<$Res>  {
  factory $MedicalSourceCopyWith(MedicalSource value, $Res Function(MedicalSource) _then) = _$MedicalSourceCopyWithImpl;
@useResult
$Res call({
 String name, String url, String? publisher, DateTime? publishedDate
});




}
/// @nodoc
class _$MedicalSourceCopyWithImpl<$Res>
    implements $MedicalSourceCopyWith<$Res> {
  _$MedicalSourceCopyWithImpl(this._self, this._then);

  final MedicalSource _self;
  final $Res Function(MedicalSource) _then;

/// Create a copy of MedicalSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? url = null,Object? publisher = freezed,Object? publishedDate = freezed,}) {
  return _then(MedicalSource(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,publishedDate: freezed == publishedDate ? _self.publishedDate : publishedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MedicalSource].
extension MedicalSourcePatterns on MedicalSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MedicalSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MedicalSource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MedicalSource value)  $default,){
final _that = this;
switch (_that) {
case _MedicalSource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MedicalSource value)?  $default,){
final _that = this;
switch (_that) {
case _MedicalSource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String url,  String? publisher,  DateTime? publishedDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MedicalSource() when $default != null:
return $default(_that.name,_that.url,_that.publisher,_that.publishedDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String url,  String? publisher,  DateTime? publishedDate)  $default,) {final _that = this;
switch (_that) {
case _MedicalSource():
return $default(_that.name,_that.url,_that.publisher,_that.publishedDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String url,  String? publisher,  DateTime? publishedDate)?  $default,) {final _that = this;
switch (_that) {
case _MedicalSource() when $default != null:
return $default(_that.name,_that.url,_that.publisher,_that.publishedDate);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(checked: true)
class _MedicalSource implements MedicalSource {
  const _MedicalSource({required this.name, required this.url, this.publisher, this.publishedDate});
  factory _MedicalSource.fromJson(Map<String, dynamic> json) => _$MedicalSourceFromJson(json);

@override final  String name;
@override final  String url;
/// Organisation or publication, e.g. the publishing body.
@override final  String? publisher;
@override final  DateTime? publishedDate;

/// Create a copy of MedicalSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MedicalSourceCopyWith<_MedicalSource> get copyWith => __$MedicalSourceCopyWithImpl<_MedicalSource>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MedicalSourceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MedicalSource&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.publisher, publisher) || other.publisher == publisher)&&(identical(other.publishedDate, publishedDate) || other.publishedDate == publishedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,url,publisher,publishedDate);
}

@override
String toString() {
    return 'MedicalSource(name: $name, url: $url, publisher: $publisher, publishedDate: $publishedDate)';
}


}

/// @nodoc
abstract mixin class _$MedicalSourceCopyWith<$Res> implements $MedicalSourceCopyWith<$Res> {
  factory _$MedicalSourceCopyWith(_MedicalSource value, $Res Function(_MedicalSource) _then) = __$MedicalSourceCopyWithImpl;
@override @useResult
$Res call({
 String name, String url, String? publisher, DateTime? publishedDate
});




}
/// @nodoc
class __$MedicalSourceCopyWithImpl<$Res>
    implements _$MedicalSourceCopyWith<$Res> {
  __$MedicalSourceCopyWithImpl(this._self, this._then);

  final _MedicalSource _self;
  final $Res Function(_MedicalSource) _then;

/// Create a copy of MedicalSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? url = null,Object? publisher = freezed,Object? publishedDate = freezed,}) {
  return _then(_MedicalSource(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,publisher: freezed == publisher ? _self.publisher : publisher // ignore: cast_nullable_to_non_nullable
as String?,publishedDate: freezed == publishedDate ? _self.publishedDate : publishedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
