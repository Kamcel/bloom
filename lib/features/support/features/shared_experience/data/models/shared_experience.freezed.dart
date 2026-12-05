// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_experience.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SharedExperience {

 String get id; String get title; String get story; ExperienceCategory get category; ExperienceAttribution get attribution; String? get displayName; List<String> get tags; DateTime get publishedAt; DateTime get updatedAt;
/// Create a copy of SharedExperience
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedExperienceCopyWith<SharedExperience> get copyWith => _$SharedExperienceCopyWithImpl<SharedExperience>(this as SharedExperience, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SharedExperience;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedExperience&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.story, _this.story) || other.story == _this.story)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.attribution, _this.attribution) || other.attribution == _this.attribution)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.publishedAt, _this.publishedAt) || other.publishedAt == _this.publishedAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as SharedExperience;
  return Object.hash(runtimeType,_this.id,_this.title,_this.story,_this.category,_this.attribution,_this.displayName,const DeepCollectionEquality().hash(_this.tags),_this.publishedAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as SharedExperience;
  return 'SharedExperience(id: ${_this.id}, title: ${_this.title}, story: ${_this.story}, category: ${_this.category}, attribution: ${_this.attribution}, displayName: ${_this.displayName}, tags: ${_this.tags}, publishedAt: ${_this.publishedAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SharedExperienceCopyWith<$Res>  {
  factory $SharedExperienceCopyWith(SharedExperience value, $Res Function(SharedExperience) _then) = _$SharedExperienceCopyWithImpl;
@useResult
$Res call({
 String id, String title, String story, ExperienceCategory category, ExperienceAttribution attribution, String? displayName, List<String> tags, DateTime publishedAt, DateTime updatedAt
});




}
/// @nodoc
class _$SharedExperienceCopyWithImpl<$Res>
    implements $SharedExperienceCopyWith<$Res> {
  _$SharedExperienceCopyWithImpl(this._self, this._then);

  final SharedExperience _self;
  final $Res Function(SharedExperience) _then;

/// Create a copy of SharedExperience
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? story = null,Object? category = null,Object? attribution = null,Object? displayName = freezed,Object? tags = null,Object? publishedAt = null,Object? updatedAt = null,}) {
  return _then(SharedExperience(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,story: null == story ? _self.story : story // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ExperienceCategory,attribution: null == attribution ? _self.attribution : attribution // ignore: cast_nullable_to_non_nullable
as ExperienceAttribution,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedExperience].
extension SharedExperiencePatterns on SharedExperience {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedExperience value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedExperience() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedExperience value)  $default,){
final _that = this;
switch (_that) {
case _SharedExperience():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedExperience value)?  $default,){
final _that = this;
switch (_that) {
case _SharedExperience() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String story,  ExperienceCategory category,  ExperienceAttribution attribution,  String? displayName,  List<String> tags,  DateTime publishedAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedExperience() when $default != null:
return $default(_that.id,_that.title,_that.story,_that.category,_that.attribution,_that.displayName,_that.tags,_that.publishedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String story,  ExperienceCategory category,  ExperienceAttribution attribution,  String? displayName,  List<String> tags,  DateTime publishedAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SharedExperience():
return $default(_that.id,_that.title,_that.story,_that.category,_that.attribution,_that.displayName,_that.tags,_that.publishedAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String story,  ExperienceCategory category,  ExperienceAttribution attribution,  String? displayName,  List<String> tags,  DateTime publishedAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SharedExperience() when $default != null:
return $default(_that.id,_that.title,_that.story,_that.category,_that.attribution,_that.displayName,_that.tags,_that.publishedAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _SharedExperience implements SharedExperience {
  const _SharedExperience({required this.id, required this.title, required this.story, required this.category, this.attribution = ExperienceAttribution.anonymous, this.displayName,  List<String> tags = const [], required this.publishedAt, required this.updatedAt}): _tags = tags;
  

@override final  String id;
@override final  String title;
@override final  String story;
@override final  ExperienceCategory category;
@override@JsonKey() final  ExperienceAttribution attribution;
@override final  String? displayName;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  DateTime publishedAt;
@override final  DateTime updatedAt;

/// Create a copy of SharedExperience
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedExperienceCopyWith<_SharedExperience> get copyWith => __$SharedExperienceCopyWithImpl<_SharedExperience>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedExperience&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.story, story) || other.story == story)&&(identical(other.category, category) || other.category == category)&&(identical(other.attribution, attribution) || other.attribution == attribution)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,story,category,attribution,displayName,const DeepCollectionEquality().hash(_tags),publishedAt,updatedAt);
}

@override
String toString() {
    return 'SharedExperience(id: $id, title: $title, story: $story, category: $category, attribution: $attribution, displayName: $displayName, tags: $tags, publishedAt: $publishedAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SharedExperienceCopyWith<$Res> implements $SharedExperienceCopyWith<$Res> {
  factory _$SharedExperienceCopyWith(_SharedExperience value, $Res Function(_SharedExperience) _then) = __$SharedExperienceCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String story, ExperienceCategory category, ExperienceAttribution attribution, String? displayName, List<String> tags, DateTime publishedAt, DateTime updatedAt
});




}
/// @nodoc
class __$SharedExperienceCopyWithImpl<$Res>
    implements _$SharedExperienceCopyWith<$Res> {
  __$SharedExperienceCopyWithImpl(this._self, this._then);

  final _SharedExperience _self;
  final $Res Function(_SharedExperience) _then;

/// Create a copy of SharedExperience
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? story = null,Object? category = null,Object? attribution = null,Object? displayName = freezed,Object? tags = null,Object? publishedAt = null,Object? updatedAt = null,}) {
  return _then(_SharedExperience(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,story: null == story ? _self.story : story // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ExperienceCategory,attribution: null == attribution ? _self.attribution : attribution // ignore: cast_nullable_to_non_nullable
as ExperienceAttribution,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,publishedAt: null == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
