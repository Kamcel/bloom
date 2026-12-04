// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mood_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MoodEntry {

 String get id;/// Local calendar date in YYYY-MM-DD format.
 String get date; DateTime get createdAt; MoodType get mood; String? get note; bool get offeredSupport; MoodSupportResponse get supportResponse; String? get journalEntryId;
/// Create a copy of MoodEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MoodEntryCopyWith<MoodEntry> get copyWith => _$MoodEntryCopyWithImpl<MoodEntry>(this as MoodEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MoodEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MoodEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.offeredSupport, _this.offeredSupport) || other.offeredSupport == _this.offeredSupport)&&(identical(other.supportResponse, _this.supportResponse) || other.supportResponse == _this.supportResponse)&&(identical(other.journalEntryId, _this.journalEntryId) || other.journalEntryId == _this.journalEntryId));
}


@override
int get hashCode {
  final _this = this as MoodEntry;
  return Object.hash(runtimeType,_this.id,_this.date,_this.createdAt,_this.mood,_this.note,_this.offeredSupport,_this.supportResponse,_this.journalEntryId);
}

@override
String toString() {
  final _this = this as MoodEntry;
  return 'MoodEntry(id: ${_this.id}, date: ${_this.date}, createdAt: ${_this.createdAt}, mood: ${_this.mood}, note: ${_this.note}, offeredSupport: ${_this.offeredSupport}, supportResponse: ${_this.supportResponse}, journalEntryId: ${_this.journalEntryId})';
}


}

/// @nodoc
abstract mixin class $MoodEntryCopyWith<$Res>  {
  factory $MoodEntryCopyWith(MoodEntry value, $Res Function(MoodEntry) _then) = _$MoodEntryCopyWithImpl;
@useResult
$Res call({
 String id, String date, DateTime createdAt, MoodType mood, String? note, bool offeredSupport, MoodSupportResponse supportResponse, String? journalEntryId
});




}
/// @nodoc
class _$MoodEntryCopyWithImpl<$Res>
    implements $MoodEntryCopyWith<$Res> {
  _$MoodEntryCopyWithImpl(this._self, this._then);

  final MoodEntry _self;
  final $Res Function(MoodEntry) _then;

/// Create a copy of MoodEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? createdAt = null,Object? mood = null,Object? note = freezed,Object? offeredSupport = null,Object? supportResponse = null,Object? journalEntryId = freezed,}) {
  return _then(MoodEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as MoodType,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,offeredSupport: null == offeredSupport ? _self.offeredSupport : offeredSupport // ignore: cast_nullable_to_non_nullable
as bool,supportResponse: null == supportResponse ? _self.supportResponse : supportResponse // ignore: cast_nullable_to_non_nullable
as MoodSupportResponse,journalEntryId: freezed == journalEntryId ? _self.journalEntryId : journalEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MoodEntry].
extension MoodEntryPatterns on MoodEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MoodEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MoodEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MoodEntry value)  $default,){
final _that = this;
switch (_that) {
case _MoodEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MoodEntry value)?  $default,){
final _that = this;
switch (_that) {
case _MoodEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String date,  DateTime createdAt,  MoodType mood,  String? note,  bool offeredSupport,  MoodSupportResponse supportResponse,  String? journalEntryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MoodEntry() when $default != null:
return $default(_that.id,_that.date,_that.createdAt,_that.mood,_that.note,_that.offeredSupport,_that.supportResponse,_that.journalEntryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String date,  DateTime createdAt,  MoodType mood,  String? note,  bool offeredSupport,  MoodSupportResponse supportResponse,  String? journalEntryId)  $default,) {final _that = this;
switch (_that) {
case _MoodEntry():
return $default(_that.id,_that.date,_that.createdAt,_that.mood,_that.note,_that.offeredSupport,_that.supportResponse,_that.journalEntryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String date,  DateTime createdAt,  MoodType mood,  String? note,  bool offeredSupport,  MoodSupportResponse supportResponse,  String? journalEntryId)?  $default,) {final _that = this;
switch (_that) {
case _MoodEntry() when $default != null:
return $default(_that.id,_that.date,_that.createdAt,_that.mood,_that.note,_that.offeredSupport,_that.supportResponse,_that.journalEntryId);case _:
  return null;

}
}

}

/// @nodoc


class _MoodEntry implements MoodEntry {
  const _MoodEntry({required this.id, required this.date, required this.createdAt, required this.mood, this.note, this.offeredSupport = false, this.supportResponse = MoodSupportResponse.none, this.journalEntryId});
  

@override final  String id;
/// Local calendar date in YYYY-MM-DD format.
@override final  String date;
@override final  DateTime createdAt;
@override final  MoodType mood;
@override final  String? note;
@override@JsonKey() final  bool offeredSupport;
@override@JsonKey() final  MoodSupportResponse supportResponse;
@override final  String? journalEntryId;

/// Create a copy of MoodEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MoodEntryCopyWith<_MoodEntry> get copyWith => __$MoodEntryCopyWithImpl<_MoodEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MoodEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.note, note) || other.note == note)&&(identical(other.offeredSupport, offeredSupport) || other.offeredSupport == offeredSupport)&&(identical(other.supportResponse, supportResponse) || other.supportResponse == supportResponse)&&(identical(other.journalEntryId, journalEntryId) || other.journalEntryId == journalEntryId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,date,createdAt,mood,note,offeredSupport,supportResponse,journalEntryId);
}

@override
String toString() {
    return 'MoodEntry(id: $id, date: $date, createdAt: $createdAt, mood: $mood, note: $note, offeredSupport: $offeredSupport, supportResponse: $supportResponse, journalEntryId: $journalEntryId)';
}


}

/// @nodoc
abstract mixin class _$MoodEntryCopyWith<$Res> implements $MoodEntryCopyWith<$Res> {
  factory _$MoodEntryCopyWith(_MoodEntry value, $Res Function(_MoodEntry) _then) = __$MoodEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String date, DateTime createdAt, MoodType mood, String? note, bool offeredSupport, MoodSupportResponse supportResponse, String? journalEntryId
});




}
/// @nodoc
class __$MoodEntryCopyWithImpl<$Res>
    implements _$MoodEntryCopyWith<$Res> {
  __$MoodEntryCopyWithImpl(this._self, this._then);

  final _MoodEntry _self;
  final $Res Function(_MoodEntry) _then;

/// Create a copy of MoodEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? createdAt = null,Object? mood = null,Object? note = freezed,Object? offeredSupport = null,Object? supportResponse = null,Object? journalEntryId = freezed,}) {
  return _then(_MoodEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as MoodType,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,offeredSupport: null == offeredSupport ? _self.offeredSupport : offeredSupport // ignore: cast_nullable_to_non_nullable
as bool,supportResponse: null == supportResponse ? _self.supportResponse : supportResponse // ignore: cast_nullable_to_non_nullable
as MoodSupportResponse,journalEntryId: freezed == journalEntryId ? _self.journalEntryId : journalEntryId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
