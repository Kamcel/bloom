// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'experience_submission.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExperienceSubmission {

 String get id; String? get authorId; String get title; String get story; ExperienceCategory get category; ExperienceAttribution get attribution; String? get displayName; bool get consentToPublish; String? get consentVersion; DateTime get createdAt; DateTime get updatedAt; ExperienceModerationStatus get moderationStatus; ExperienceSyncStatus get syncStatus; String? get moderationFeedback;
/// Create a copy of ExperienceSubmission
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExperienceSubmissionCopyWith<ExperienceSubmission> get copyWith => _$ExperienceSubmissionCopyWithImpl<ExperienceSubmission>(this as ExperienceSubmission, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExperienceSubmission;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExperienceSubmission&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.authorId, _this.authorId) || other.authorId == _this.authorId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.story, _this.story) || other.story == _this.story)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.attribution, _this.attribution) || other.attribution == _this.attribution)&&(identical(other.displayName, _this.displayName) || other.displayName == _this.displayName)&&(identical(other.consentToPublish, _this.consentToPublish) || other.consentToPublish == _this.consentToPublish)&&(identical(other.consentVersion, _this.consentVersion) || other.consentVersion == _this.consentVersion)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.moderationStatus, _this.moderationStatus) || other.moderationStatus == _this.moderationStatus)&&(identical(other.syncStatus, _this.syncStatus) || other.syncStatus == _this.syncStatus)&&(identical(other.moderationFeedback, _this.moderationFeedback) || other.moderationFeedback == _this.moderationFeedback));
}


@override
int get hashCode {
  final _this = this as ExperienceSubmission;
  return Object.hash(runtimeType,_this.id,_this.authorId,_this.title,_this.story,_this.category,_this.attribution,_this.displayName,_this.consentToPublish,_this.consentVersion,_this.createdAt,_this.updatedAt,_this.moderationStatus,_this.syncStatus,_this.moderationFeedback);
}

@override
String toString() {
  final _this = this as ExperienceSubmission;
  return 'ExperienceSubmission(id: ${_this.id}, authorId: ${_this.authorId}, title: ${_this.title}, story: ${_this.story}, category: ${_this.category}, attribution: ${_this.attribution}, displayName: ${_this.displayName}, consentToPublish: ${_this.consentToPublish}, consentVersion: ${_this.consentVersion}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, moderationStatus: ${_this.moderationStatus}, syncStatus: ${_this.syncStatus}, moderationFeedback: ${_this.moderationFeedback})';
}


}

/// @nodoc
abstract mixin class $ExperienceSubmissionCopyWith<$Res>  {
  factory $ExperienceSubmissionCopyWith(ExperienceSubmission value, $Res Function(ExperienceSubmission) _then) = _$ExperienceSubmissionCopyWithImpl;
@useResult
$Res call({
 String id, String? authorId, String title, String story, ExperienceCategory category, ExperienceAttribution attribution, String? displayName, bool consentToPublish, String? consentVersion, DateTime createdAt, DateTime updatedAt, ExperienceModerationStatus moderationStatus, ExperienceSyncStatus syncStatus, String? moderationFeedback
});




}
/// @nodoc
class _$ExperienceSubmissionCopyWithImpl<$Res>
    implements $ExperienceSubmissionCopyWith<$Res> {
  _$ExperienceSubmissionCopyWithImpl(this._self, this._then);

  final ExperienceSubmission _self;
  final $Res Function(ExperienceSubmission) _then;

/// Create a copy of ExperienceSubmission
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? authorId = freezed,Object? title = null,Object? story = null,Object? category = null,Object? attribution = null,Object? displayName = freezed,Object? consentToPublish = null,Object? consentVersion = freezed,Object? createdAt = null,Object? updatedAt = null,Object? moderationStatus = null,Object? syncStatus = null,Object? moderationFeedback = freezed,}) {
  return _then(ExperienceSubmission(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorId: freezed == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,story: null == story ? _self.story : story // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ExperienceCategory,attribution: null == attribution ? _self.attribution : attribution // ignore: cast_nullable_to_non_nullable
as ExperienceAttribution,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,consentToPublish: null == consentToPublish ? _self.consentToPublish : consentToPublish // ignore: cast_nullable_to_non_nullable
as bool,consentVersion: freezed == consentVersion ? _self.consentVersion : consentVersion // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,moderationStatus: null == moderationStatus ? _self.moderationStatus : moderationStatus // ignore: cast_nullable_to_non_nullable
as ExperienceModerationStatus,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as ExperienceSyncStatus,moderationFeedback: freezed == moderationFeedback ? _self.moderationFeedback : moderationFeedback // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ExperienceSubmission].
extension ExperienceSubmissionPatterns on ExperienceSubmission {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExperienceSubmission value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExperienceSubmission() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExperienceSubmission value)  $default,){
final _that = this;
switch (_that) {
case _ExperienceSubmission():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExperienceSubmission value)?  $default,){
final _that = this;
switch (_that) {
case _ExperienceSubmission() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? authorId,  String title,  String story,  ExperienceCategory category,  ExperienceAttribution attribution,  String? displayName,  bool consentToPublish,  String? consentVersion,  DateTime createdAt,  DateTime updatedAt,  ExperienceModerationStatus moderationStatus,  ExperienceSyncStatus syncStatus,  String? moderationFeedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExperienceSubmission() when $default != null:
return $default(_that.id,_that.authorId,_that.title,_that.story,_that.category,_that.attribution,_that.displayName,_that.consentToPublish,_that.consentVersion,_that.createdAt,_that.updatedAt,_that.moderationStatus,_that.syncStatus,_that.moderationFeedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? authorId,  String title,  String story,  ExperienceCategory category,  ExperienceAttribution attribution,  String? displayName,  bool consentToPublish,  String? consentVersion,  DateTime createdAt,  DateTime updatedAt,  ExperienceModerationStatus moderationStatus,  ExperienceSyncStatus syncStatus,  String? moderationFeedback)  $default,) {final _that = this;
switch (_that) {
case _ExperienceSubmission():
return $default(_that.id,_that.authorId,_that.title,_that.story,_that.category,_that.attribution,_that.displayName,_that.consentToPublish,_that.consentVersion,_that.createdAt,_that.updatedAt,_that.moderationStatus,_that.syncStatus,_that.moderationFeedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? authorId,  String title,  String story,  ExperienceCategory category,  ExperienceAttribution attribution,  String? displayName,  bool consentToPublish,  String? consentVersion,  DateTime createdAt,  DateTime updatedAt,  ExperienceModerationStatus moderationStatus,  ExperienceSyncStatus syncStatus,  String? moderationFeedback)?  $default,) {final _that = this;
switch (_that) {
case _ExperienceSubmission() when $default != null:
return $default(_that.id,_that.authorId,_that.title,_that.story,_that.category,_that.attribution,_that.displayName,_that.consentToPublish,_that.consentVersion,_that.createdAt,_that.updatedAt,_that.moderationStatus,_that.syncStatus,_that.moderationFeedback);case _:
  return null;

}
}

}

/// @nodoc


class _ExperienceSubmission implements ExperienceSubmission {
  const _ExperienceSubmission({required this.id, this.authorId, required this.title, required this.story, required this.category, this.attribution = ExperienceAttribution.anonymous, this.displayName, this.consentToPublish = false, this.consentVersion, required this.createdAt, required this.updatedAt, this.moderationStatus = ExperienceModerationStatus.draft, this.syncStatus = ExperienceSyncStatus.pending, this.moderationFeedback});
  

@override final  String id;
@override final  String? authorId;
@override final  String title;
@override final  String story;
@override final  ExperienceCategory category;
@override@JsonKey() final  ExperienceAttribution attribution;
@override final  String? displayName;
@override@JsonKey() final  bool consentToPublish;
@override final  String? consentVersion;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey() final  ExperienceModerationStatus moderationStatus;
@override@JsonKey() final  ExperienceSyncStatus syncStatus;
@override final  String? moderationFeedback;

/// Create a copy of ExperienceSubmission
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExperienceSubmissionCopyWith<_ExperienceSubmission> get copyWith => __$ExperienceSubmissionCopyWithImpl<_ExperienceSubmission>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExperienceSubmission&&(identical(other.id, id) || other.id == id)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.title, title) || other.title == title)&&(identical(other.story, story) || other.story == story)&&(identical(other.category, category) || other.category == category)&&(identical(other.attribution, attribution) || other.attribution == attribution)&&(identical(other.displayName, displayName) || other.displayName == displayName)&&(identical(other.consentToPublish, consentToPublish) || other.consentToPublish == consentToPublish)&&(identical(other.consentVersion, consentVersion) || other.consentVersion == consentVersion)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.moderationStatus, moderationStatus) || other.moderationStatus == moderationStatus)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.moderationFeedback, moderationFeedback) || other.moderationFeedback == moderationFeedback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,authorId,title,story,category,attribution,displayName,consentToPublish,consentVersion,createdAt,updatedAt,moderationStatus,syncStatus,moderationFeedback);
}

@override
String toString() {
    return 'ExperienceSubmission(id: $id, authorId: $authorId, title: $title, story: $story, category: $category, attribution: $attribution, displayName: $displayName, consentToPublish: $consentToPublish, consentVersion: $consentVersion, createdAt: $createdAt, updatedAt: $updatedAt, moderationStatus: $moderationStatus, syncStatus: $syncStatus, moderationFeedback: $moderationFeedback)';
}


}

/// @nodoc
abstract mixin class _$ExperienceSubmissionCopyWith<$Res> implements $ExperienceSubmissionCopyWith<$Res> {
  factory _$ExperienceSubmissionCopyWith(_ExperienceSubmission value, $Res Function(_ExperienceSubmission) _then) = __$ExperienceSubmissionCopyWithImpl;
@override @useResult
$Res call({
 String id, String? authorId, String title, String story, ExperienceCategory category, ExperienceAttribution attribution, String? displayName, bool consentToPublish, String? consentVersion, DateTime createdAt, DateTime updatedAt, ExperienceModerationStatus moderationStatus, ExperienceSyncStatus syncStatus, String? moderationFeedback
});




}
/// @nodoc
class __$ExperienceSubmissionCopyWithImpl<$Res>
    implements _$ExperienceSubmissionCopyWith<$Res> {
  __$ExperienceSubmissionCopyWithImpl(this._self, this._then);

  final _ExperienceSubmission _self;
  final $Res Function(_ExperienceSubmission) _then;

/// Create a copy of ExperienceSubmission
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? authorId = freezed,Object? title = null,Object? story = null,Object? category = null,Object? attribution = null,Object? displayName = freezed,Object? consentToPublish = null,Object? consentVersion = freezed,Object? createdAt = null,Object? updatedAt = null,Object? moderationStatus = null,Object? syncStatus = null,Object? moderationFeedback = freezed,}) {
  return _then(_ExperienceSubmission(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorId: freezed == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,story: null == story ? _self.story : story // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as ExperienceCategory,attribution: null == attribution ? _self.attribution : attribution // ignore: cast_nullable_to_non_nullable
as ExperienceAttribution,displayName: freezed == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String?,consentToPublish: null == consentToPublish ? _self.consentToPublish : consentToPublish // ignore: cast_nullable_to_non_nullable
as bool,consentVersion: freezed == consentVersion ? _self.consentVersion : consentVersion // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,moderationStatus: null == moderationStatus ? _self.moderationStatus : moderationStatus // ignore: cast_nullable_to_non_nullable
as ExperienceModerationStatus,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as ExperienceSyncStatus,moderationFeedback: freezed == moderationFeedback ? _self.moderationFeedback : moderationFeedback // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
