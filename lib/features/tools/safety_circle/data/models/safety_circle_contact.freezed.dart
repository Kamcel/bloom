// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'safety_circle_contact.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SafetyCircleContact {

 String get id; SafetyCircleSlot get slot; String get name; String? get phoneNumber; String? get address; String? get town; String? get lga; bool get isOpen24Hours; bool get isHidden; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of SafetyCircleContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SafetyCircleContactCopyWith<SafetyCircleContact> get copyWith => _$SafetyCircleContactCopyWithImpl<SafetyCircleContact>(this as SafetyCircleContact, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SafetyCircleContact;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SafetyCircleContact&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.slot, _this.slot) || other.slot == _this.slot)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.phoneNumber, _this.phoneNumber) || other.phoneNumber == _this.phoneNumber)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.town, _this.town) || other.town == _this.town)&&(identical(other.lga, _this.lga) || other.lga == _this.lga)&&(identical(other.isOpen24Hours, _this.isOpen24Hours) || other.isOpen24Hours == _this.isOpen24Hours)&&(identical(other.isHidden, _this.isHidden) || other.isHidden == _this.isHidden)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as SafetyCircleContact;
  return Object.hash(runtimeType,_this.id,_this.slot,_this.name,_this.phoneNumber,_this.address,_this.town,_this.lga,_this.isOpen24Hours,_this.isHidden,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as SafetyCircleContact;
  return 'SafetyCircleContact(id: ${_this.id}, slot: ${_this.slot}, name: ${_this.name}, phoneNumber: ${_this.phoneNumber}, address: ${_this.address}, town: ${_this.town}, lga: ${_this.lga}, isOpen24Hours: ${_this.isOpen24Hours}, isHidden: ${_this.isHidden}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $SafetyCircleContactCopyWith<$Res>  {
  factory $SafetyCircleContactCopyWith(SafetyCircleContact value, $Res Function(SafetyCircleContact) _then) = _$SafetyCircleContactCopyWithImpl;
@useResult
$Res call({
 String id, SafetyCircleSlot slot, String name, String? phoneNumber, String? address, String? town, String? lga, bool isOpen24Hours, bool isHidden, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$SafetyCircleContactCopyWithImpl<$Res>
    implements $SafetyCircleContactCopyWith<$Res> {
  _$SafetyCircleContactCopyWithImpl(this._self, this._then);

  final SafetyCircleContact _self;
  final $Res Function(SafetyCircleContact) _then;

/// Create a copy of SafetyCircleContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slot = null,Object? name = null,Object? phoneNumber = freezed,Object? address = freezed,Object? town = freezed,Object? lga = freezed,Object? isOpen24Hours = null,Object? isHidden = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(SafetyCircleContact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as SafetyCircleSlot,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,town: freezed == town ? _self.town : town // ignore: cast_nullable_to_non_nullable
as String?,lga: freezed == lga ? _self.lga : lga // ignore: cast_nullable_to_non_nullable
as String?,isOpen24Hours: null == isOpen24Hours ? _self.isOpen24Hours : isOpen24Hours // ignore: cast_nullable_to_non_nullable
as bool,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SafetyCircleContact].
extension SafetyCircleContactPatterns on SafetyCircleContact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SafetyCircleContact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SafetyCircleContact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SafetyCircleContact value)  $default,){
final _that = this;
switch (_that) {
case _SafetyCircleContact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SafetyCircleContact value)?  $default,){
final _that = this;
switch (_that) {
case _SafetyCircleContact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  SafetyCircleSlot slot,  String name,  String? phoneNumber,  String? address,  String? town,  String? lga,  bool isOpen24Hours,  bool isHidden,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SafetyCircleContact() when $default != null:
return $default(_that.id,_that.slot,_that.name,_that.phoneNumber,_that.address,_that.town,_that.lga,_that.isOpen24Hours,_that.isHidden,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  SafetyCircleSlot slot,  String name,  String? phoneNumber,  String? address,  String? town,  String? lga,  bool isOpen24Hours,  bool isHidden,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SafetyCircleContact():
return $default(_that.id,_that.slot,_that.name,_that.phoneNumber,_that.address,_that.town,_that.lga,_that.isOpen24Hours,_that.isHidden,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  SafetyCircleSlot slot,  String name,  String? phoneNumber,  String? address,  String? town,  String? lga,  bool isOpen24Hours,  bool isHidden,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SafetyCircleContact() when $default != null:
return $default(_that.id,_that.slot,_that.name,_that.phoneNumber,_that.address,_that.town,_that.lga,_that.isOpen24Hours,_that.isHidden,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _SafetyCircleContact implements SafetyCircleContact {
  const _SafetyCircleContact({required this.id, required this.slot, required this.name, this.phoneNumber, this.address, this.town, this.lga, this.isOpen24Hours = false, this.isHidden = false, required this.createdAt, required this.updatedAt});
  

@override final  String id;
@override final  SafetyCircleSlot slot;
@override final  String name;
@override final  String? phoneNumber;
@override final  String? address;
@override final  String? town;
@override final  String? lga;
@override@JsonKey() final  bool isOpen24Hours;
@override@JsonKey() final  bool isHidden;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of SafetyCircleContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SafetyCircleContactCopyWith<_SafetyCircleContact> get copyWith => __$SafetyCircleContactCopyWithImpl<_SafetyCircleContact>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SafetyCircleContact&&(identical(other.id, id) || other.id == id)&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.name, name) || other.name == name)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.address, address) || other.address == address)&&(identical(other.town, town) || other.town == town)&&(identical(other.lga, lga) || other.lga == lga)&&(identical(other.isOpen24Hours, isOpen24Hours) || other.isOpen24Hours == isOpen24Hours)&&(identical(other.isHidden, isHidden) || other.isHidden == isHidden)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,slot,name,phoneNumber,address,town,lga,isOpen24Hours,isHidden,createdAt,updatedAt);
}

@override
String toString() {
    return 'SafetyCircleContact(id: $id, slot: $slot, name: $name, phoneNumber: $phoneNumber, address: $address, town: $town, lga: $lga, isOpen24Hours: $isOpen24Hours, isHidden: $isHidden, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SafetyCircleContactCopyWith<$Res> implements $SafetyCircleContactCopyWith<$Res> {
  factory _$SafetyCircleContactCopyWith(_SafetyCircleContact value, $Res Function(_SafetyCircleContact) _then) = __$SafetyCircleContactCopyWithImpl;
@override @useResult
$Res call({
 String id, SafetyCircleSlot slot, String name, String? phoneNumber, String? address, String? town, String? lga, bool isOpen24Hours, bool isHidden, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$SafetyCircleContactCopyWithImpl<$Res>
    implements _$SafetyCircleContactCopyWith<$Res> {
  __$SafetyCircleContactCopyWithImpl(this._self, this._then);

  final _SafetyCircleContact _self;
  final $Res Function(_SafetyCircleContact) _then;

/// Create a copy of SafetyCircleContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slot = null,Object? name = null,Object? phoneNumber = freezed,Object? address = freezed,Object? town = freezed,Object? lga = freezed,Object? isOpen24Hours = null,Object? isHidden = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_SafetyCircleContact(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as SafetyCircleSlot,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: freezed == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,town: freezed == town ? _self.town : town // ignore: cast_nullable_to_non_nullable
as String?,lga: freezed == lga ? _self.lga : lga // ignore: cast_nullable_to_non_nullable
as String?,isOpen24Hours: null == isOpen24Hours ? _self.isOpen24Hours : isOpen24Hours // ignore: cast_nullable_to_non_nullable
as bool,isHidden: null == isHidden ? _self.isHidden : isHidden // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
