// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pregnancy_info_content.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PregnancyInfoContent {

 String get title; String get description; List<MedicalSource> get sources;
/// Create a copy of PregnancyInfoContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PregnancyInfoContentCopyWith<PregnancyInfoContent> get copyWith => _$PregnancyInfoContentCopyWithImpl<PregnancyInfoContent>(this as PregnancyInfoContent, _$identity);

  /// Serializes this PregnancyInfoContent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PregnancyInfoContent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PregnancyInfoContent&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.sources, _this.sources));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PregnancyInfoContent;
  return Object.hash(runtimeType,_this.title,_this.description,const DeepCollectionEquality().hash(_this.sources));
}

@override
String toString() {
  final _this = this as PregnancyInfoContent;
  return 'PregnancyInfoContent(title: ${_this.title}, description: ${_this.description}, sources: ${_this.sources})';
}


}

/// @nodoc
abstract mixin class $PregnancyInfoContentCopyWith<$Res>  {
  factory $PregnancyInfoContentCopyWith(PregnancyInfoContent value, $Res Function(PregnancyInfoContent) _then) = _$PregnancyInfoContentCopyWithImpl;
@useResult
$Res call({
 String title, String description, List<MedicalSource> sources
});




}
/// @nodoc
class _$PregnancyInfoContentCopyWithImpl<$Res>
    implements $PregnancyInfoContentCopyWith<$Res> {
  _$PregnancyInfoContentCopyWithImpl(this._self, this._then);

  final PregnancyInfoContent _self;
  final $Res Function(PregnancyInfoContent) _then;

/// Create a copy of PregnancyInfoContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = null,Object? sources = null,}) {
  return _then(PregnancyInfoContent(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<MedicalSource>,
  ));
}

}


/// Adds pattern-matching-related methods to [PregnancyInfoContent].
extension PregnancyInfoContentPatterns on PregnancyInfoContent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PregnancyInfoContent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PregnancyInfoContent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PregnancyInfoContent value)  $default,){
final _that = this;
switch (_that) {
case _PregnancyInfoContent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PregnancyInfoContent value)?  $default,){
final _that = this;
switch (_that) {
case _PregnancyInfoContent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String description,  List<MedicalSource> sources)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PregnancyInfoContent() when $default != null:
return $default(_that.title,_that.description,_that.sources);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String description,  List<MedicalSource> sources)  $default,) {final _that = this;
switch (_that) {
case _PregnancyInfoContent():
return $default(_that.title,_that.description,_that.sources);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String description,  List<MedicalSource> sources)?  $default,) {final _that = this;
switch (_that) {
case _PregnancyInfoContent() when $default != null:
return $default(_that.title,_that.description,_that.sources);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(checked: true, explicitToJson: true)
class _PregnancyInfoContent implements PregnancyInfoContent {
  const _PregnancyInfoContent({required this.title, required this.description, required  List<MedicalSource> sources}): _sources = sources;
  factory _PregnancyInfoContent.fromJson(Map<String, dynamic> json) => _$PregnancyInfoContentFromJson(json);

@override final  String title;
@override final  String description;
 final  List<MedicalSource> _sources;
@override List<MedicalSource> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}


/// Create a copy of PregnancyInfoContent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PregnancyInfoContentCopyWith<_PregnancyInfoContent> get copyWith => __$PregnancyInfoContentCopyWithImpl<_PregnancyInfoContent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PregnancyInfoContentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PregnancyInfoContent&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.sources, _sources));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,description,const DeepCollectionEquality().hash(_sources));
}

@override
String toString() {
    return 'PregnancyInfoContent(title: $title, description: $description, sources: $sources)';
}


}

/// @nodoc
abstract mixin class _$PregnancyInfoContentCopyWith<$Res> implements $PregnancyInfoContentCopyWith<$Res> {
  factory _$PregnancyInfoContentCopyWith(_PregnancyInfoContent value, $Res Function(_PregnancyInfoContent) _then) = __$PregnancyInfoContentCopyWithImpl;
@override @useResult
$Res call({
 String title, String description, List<MedicalSource> sources
});




}
/// @nodoc
class __$PregnancyInfoContentCopyWithImpl<$Res>
    implements _$PregnancyInfoContentCopyWith<$Res> {
  __$PregnancyInfoContentCopyWithImpl(this._self, this._then);

  final _PregnancyInfoContent _self;
  final $Res Function(_PregnancyInfoContent) _then;

/// Create a copy of PregnancyInfoContent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,Object? sources = null,}) {
  return _then(_PregnancyInfoContent(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<MedicalSource>,
  ));
}


}

// dart format on
