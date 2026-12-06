// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'calm_practice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CalmPractice {

 CalmPracticeId get id; String get title; String get description; int get estimatedDurationMinutes; List<String> get safetyNotes; List<CalmPracticeStep> get steps;
/// Create a copy of CalmPractice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalmPracticeCopyWith<CalmPractice> get copyWith => _$CalmPracticeCopyWithImpl<CalmPractice>(this as CalmPractice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalmPractice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalmPractice&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.estimatedDurationMinutes, _this.estimatedDurationMinutes) || other.estimatedDurationMinutes == _this.estimatedDurationMinutes)&&const DeepCollectionEquality().equals(other.safetyNotes, _this.safetyNotes)&&const DeepCollectionEquality().equals(other.steps, _this.steps));
}


@override
int get hashCode {
  final _this = this as CalmPractice;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.estimatedDurationMinutes,const DeepCollectionEquality().hash(_this.safetyNotes),const DeepCollectionEquality().hash(_this.steps));
}

@override
String toString() {
  final _this = this as CalmPractice;
  return 'CalmPractice(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, estimatedDurationMinutes: ${_this.estimatedDurationMinutes}, safetyNotes: ${_this.safetyNotes}, steps: ${_this.steps})';
}


}

/// @nodoc
abstract mixin class $CalmPracticeCopyWith<$Res>  {
  factory $CalmPracticeCopyWith(CalmPractice value, $Res Function(CalmPractice) _then) = _$CalmPracticeCopyWithImpl;
@useResult
$Res call({
 CalmPracticeId id, String title, String description, int estimatedDurationMinutes, List<String> safetyNotes, List<CalmPracticeStep> steps
});




}
/// @nodoc
class _$CalmPracticeCopyWithImpl<$Res>
    implements $CalmPracticeCopyWith<$Res> {
  _$CalmPracticeCopyWithImpl(this._self, this._then);

  final CalmPractice _self;
  final $Res Function(CalmPractice) _then;

/// Create a copy of CalmPractice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? estimatedDurationMinutes = null,Object? safetyNotes = null,Object? steps = null,}) {
  return _then(CalmPractice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CalmPracticeId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,estimatedDurationMinutes: null == estimatedDurationMinutes ? _self.estimatedDurationMinutes : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,safetyNotes: null == safetyNotes ? _self.safetyNotes : safetyNotes // ignore: cast_nullable_to_non_nullable
as List<String>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as List<CalmPracticeStep>,
  ));
}

}


/// Adds pattern-matching-related methods to [CalmPractice].
extension CalmPracticePatterns on CalmPractice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalmPractice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalmPractice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalmPractice value)  $default,){
final _that = this;
switch (_that) {
case _CalmPractice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalmPractice value)?  $default,){
final _that = this;
switch (_that) {
case _CalmPractice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CalmPracticeId id,  String title,  String description,  int estimatedDurationMinutes,  List<String> safetyNotes,  List<CalmPracticeStep> steps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalmPractice() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.estimatedDurationMinutes,_that.safetyNotes,_that.steps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CalmPracticeId id,  String title,  String description,  int estimatedDurationMinutes,  List<String> safetyNotes,  List<CalmPracticeStep> steps)  $default,) {final _that = this;
switch (_that) {
case _CalmPractice():
return $default(_that.id,_that.title,_that.description,_that.estimatedDurationMinutes,_that.safetyNotes,_that.steps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CalmPracticeId id,  String title,  String description,  int estimatedDurationMinutes,  List<String> safetyNotes,  List<CalmPracticeStep> steps)?  $default,) {final _that = this;
switch (_that) {
case _CalmPractice() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.estimatedDurationMinutes,_that.safetyNotes,_that.steps);case _:
  return null;

}
}

}

/// @nodoc


class _CalmPractice implements CalmPractice {
  const _CalmPractice({required this.id, required this.title, required this.description, required this.estimatedDurationMinutes, required  List<String> safetyNotes, required  List<CalmPracticeStep> steps}): _safetyNotes = safetyNotes,_steps = steps;
  

@override final  CalmPracticeId id;
@override final  String title;
@override final  String description;
@override final  int estimatedDurationMinutes;
 final  List<String> _safetyNotes;
@override List<String> get safetyNotes {
  if (_safetyNotes is EqualUnmodifiableListView) return _safetyNotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_safetyNotes);
}

 final  List<CalmPracticeStep> _steps;
@override List<CalmPracticeStep> get steps {
  if (_steps is EqualUnmodifiableListView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_steps);
}


/// Create a copy of CalmPractice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalmPracticeCopyWith<_CalmPractice> get copyWith => __$CalmPracticeCopyWithImpl<_CalmPractice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalmPractice&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.estimatedDurationMinutes, estimatedDurationMinutes) || other.estimatedDurationMinutes == estimatedDurationMinutes)&&const DeepCollectionEquality().equals(other.safetyNotes, _safetyNotes)&&const DeepCollectionEquality().equals(other.steps, _steps));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,estimatedDurationMinutes,const DeepCollectionEquality().hash(_safetyNotes),const DeepCollectionEquality().hash(_steps));
}

@override
String toString() {
    return 'CalmPractice(id: $id, title: $title, description: $description, estimatedDurationMinutes: $estimatedDurationMinutes, safetyNotes: $safetyNotes, steps: $steps)';
}


}

/// @nodoc
abstract mixin class _$CalmPracticeCopyWith<$Res> implements $CalmPracticeCopyWith<$Res> {
  factory _$CalmPracticeCopyWith(_CalmPractice value, $Res Function(_CalmPractice) _then) = __$CalmPracticeCopyWithImpl;
@override @useResult
$Res call({
 CalmPracticeId id, String title, String description, int estimatedDurationMinutes, List<String> safetyNotes, List<CalmPracticeStep> steps
});




}
/// @nodoc
class __$CalmPracticeCopyWithImpl<$Res>
    implements _$CalmPracticeCopyWith<$Res> {
  __$CalmPracticeCopyWithImpl(this._self, this._then);

  final _CalmPractice _self;
  final $Res Function(_CalmPractice) _then;

/// Create a copy of CalmPractice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? estimatedDurationMinutes = null,Object? safetyNotes = null,Object? steps = null,}) {
  return _then(_CalmPractice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CalmPracticeId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,estimatedDurationMinutes: null == estimatedDurationMinutes ? _self.estimatedDurationMinutes : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
as int,safetyNotes: null == safetyNotes ? _self._safetyNotes : safetyNotes // ignore: cast_nullable_to_non_nullable
as List<String>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as List<CalmPracticeStep>,
  ));
}


}

/// @nodoc
mixin _$CalmPracticeStep {

 int get stepNumber; String get title; String get instruction;
/// Create a copy of CalmPracticeStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalmPracticeStepCopyWith<CalmPracticeStep> get copyWith => _$CalmPracticeStepCopyWithImpl<CalmPracticeStep>(this as CalmPracticeStep, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalmPracticeStep;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalmPracticeStep&&(identical(other.stepNumber, _this.stepNumber) || other.stepNumber == _this.stepNumber)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.instruction, _this.instruction) || other.instruction == _this.instruction));
}


@override
int get hashCode {
  final _this = this as CalmPracticeStep;
  return Object.hash(runtimeType,_this.stepNumber,_this.title,_this.instruction);
}

@override
String toString() {
  final _this = this as CalmPracticeStep;
  return 'CalmPracticeStep(stepNumber: ${_this.stepNumber}, title: ${_this.title}, instruction: ${_this.instruction})';
}


}

/// @nodoc
abstract mixin class $CalmPracticeStepCopyWith<$Res>  {
  factory $CalmPracticeStepCopyWith(CalmPracticeStep value, $Res Function(CalmPracticeStep) _then) = _$CalmPracticeStepCopyWithImpl;
@useResult
$Res call({
 int stepNumber, String title, String instruction
});




}
/// @nodoc
class _$CalmPracticeStepCopyWithImpl<$Res>
    implements $CalmPracticeStepCopyWith<$Res> {
  _$CalmPracticeStepCopyWithImpl(this._self, this._then);

  final CalmPracticeStep _self;
  final $Res Function(CalmPracticeStep) _then;

/// Create a copy of CalmPracticeStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stepNumber = null,Object? title = null,Object? instruction = null,}) {
  return _then(CalmPracticeStep(
stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,instruction: null == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CalmPracticeStep].
extension CalmPracticeStepPatterns on CalmPracticeStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalmPracticeStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalmPracticeStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalmPracticeStep value)  $default,){
final _that = this;
switch (_that) {
case _CalmPracticeStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalmPracticeStep value)?  $default,){
final _that = this;
switch (_that) {
case _CalmPracticeStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int stepNumber,  String title,  String instruction)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalmPracticeStep() when $default != null:
return $default(_that.stepNumber,_that.title,_that.instruction);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int stepNumber,  String title,  String instruction)  $default,) {final _that = this;
switch (_that) {
case _CalmPracticeStep():
return $default(_that.stepNumber,_that.title,_that.instruction);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int stepNumber,  String title,  String instruction)?  $default,) {final _that = this;
switch (_that) {
case _CalmPracticeStep() when $default != null:
return $default(_that.stepNumber,_that.title,_that.instruction);case _:
  return null;

}
}

}

/// @nodoc


class _CalmPracticeStep implements CalmPracticeStep {
  const _CalmPracticeStep({required this.stepNumber, required this.title, required this.instruction});
  

@override final  int stepNumber;
@override final  String title;
@override final  String instruction;

/// Create a copy of CalmPracticeStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalmPracticeStepCopyWith<_CalmPracticeStep> get copyWith => __$CalmPracticeStepCopyWithImpl<_CalmPracticeStep>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalmPracticeStep&&(identical(other.stepNumber, stepNumber) || other.stepNumber == stepNumber)&&(identical(other.title, title) || other.title == title)&&(identical(other.instruction, instruction) || other.instruction == instruction));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stepNumber,title,instruction);
}

@override
String toString() {
    return 'CalmPracticeStep(stepNumber: $stepNumber, title: $title, instruction: $instruction)';
}


}

/// @nodoc
abstract mixin class _$CalmPracticeStepCopyWith<$Res> implements $CalmPracticeStepCopyWith<$Res> {
  factory _$CalmPracticeStepCopyWith(_CalmPracticeStep value, $Res Function(_CalmPracticeStep) _then) = __$CalmPracticeStepCopyWithImpl;
@override @useResult
$Res call({
 int stepNumber, String title, String instruction
});




}
/// @nodoc
class __$CalmPracticeStepCopyWithImpl<$Res>
    implements _$CalmPracticeStepCopyWith<$Res> {
  __$CalmPracticeStepCopyWithImpl(this._self, this._then);

  final _CalmPracticeStep _self;
  final $Res Function(_CalmPracticeStep) _then;

/// Create a copy of CalmPracticeStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stepNumber = null,Object? title = null,Object? instruction = null,}) {
  return _then(_CalmPracticeStep(
stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,instruction: null == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
