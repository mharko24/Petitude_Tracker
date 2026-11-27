// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_place.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServicePlace {

 String get id;@JsonKey(name: 'clinic_name') String get name;@JsonKey(name: 'service_type') String get type; String? get address; String? get contactNumber; double? get latitude; double? get longitude; double? get rating;@JsonKey(name: 'emergency_supported') bool get emergencySupported;
/// Create a copy of ServicePlace
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServicePlaceCopyWith<ServicePlace> get copyWith => _$ServicePlaceCopyWithImpl<ServicePlace>(this as ServicePlace, _$identity);

  /// Serializes this ServicePlace to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServicePlace&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.address, address) || other.address == address)&&(identical(other.contactNumber, contactNumber) || other.contactNumber == contactNumber)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.emergencySupported, emergencySupported) || other.emergencySupported == emergencySupported));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,address,contactNumber,latitude,longitude,rating,emergencySupported);

@override
String toString() {
  return 'ServicePlace(id: $id, name: $name, type: $type, address: $address, contactNumber: $contactNumber, latitude: $latitude, longitude: $longitude, rating: $rating, emergencySupported: $emergencySupported)';
}


}

/// @nodoc
abstract mixin class $ServicePlaceCopyWith<$Res>  {
  factory $ServicePlaceCopyWith(ServicePlace value, $Res Function(ServicePlace) _then) = _$ServicePlaceCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'clinic_name') String name,@JsonKey(name: 'service_type') String type, String? address, String? contactNumber, double? latitude, double? longitude, double? rating,@JsonKey(name: 'emergency_supported') bool emergencySupported
});




}
/// @nodoc
class _$ServicePlaceCopyWithImpl<$Res>
    implements $ServicePlaceCopyWith<$Res> {
  _$ServicePlaceCopyWithImpl(this._self, this._then);

  final ServicePlace _self;
  final $Res Function(ServicePlace) _then;

/// Create a copy of ServicePlace
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? address = freezed,Object? contactNumber = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? rating = freezed,Object? emergencySupported = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,contactNumber: freezed == contactNumber ? _self.contactNumber : contactNumber // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,emergencySupported: null == emergencySupported ? _self.emergencySupported : emergencySupported // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ServicePlace].
extension ServicePlacePatterns on ServicePlace {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServicePlace value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServicePlace() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServicePlace value)  $default,){
final _that = this;
switch (_that) {
case _ServicePlace():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServicePlace value)?  $default,){
final _that = this;
switch (_that) {
case _ServicePlace() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'clinic_name')  String name, @JsonKey(name: 'service_type')  String type,  String? address,  String? contactNumber,  double? latitude,  double? longitude,  double? rating, @JsonKey(name: 'emergency_supported')  bool emergencySupported)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServicePlace() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.address,_that.contactNumber,_that.latitude,_that.longitude,_that.rating,_that.emergencySupported);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'clinic_name')  String name, @JsonKey(name: 'service_type')  String type,  String? address,  String? contactNumber,  double? latitude,  double? longitude,  double? rating, @JsonKey(name: 'emergency_supported')  bool emergencySupported)  $default,) {final _that = this;
switch (_that) {
case _ServicePlace():
return $default(_that.id,_that.name,_that.type,_that.address,_that.contactNumber,_that.latitude,_that.longitude,_that.rating,_that.emergencySupported);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'clinic_name')  String name, @JsonKey(name: 'service_type')  String type,  String? address,  String? contactNumber,  double? latitude,  double? longitude,  double? rating, @JsonKey(name: 'emergency_supported')  bool emergencySupported)?  $default,) {final _that = this;
switch (_that) {
case _ServicePlace() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.address,_that.contactNumber,_that.latitude,_that.longitude,_that.rating,_that.emergencySupported);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServicePlace implements ServicePlace {
  const _ServicePlace({required this.id, @JsonKey(name: 'clinic_name') required this.name, @JsonKey(name: 'service_type') required this.type, this.address, this.contactNumber, this.latitude, this.longitude, this.rating, @JsonKey(name: 'emergency_supported') required this.emergencySupported});
  factory _ServicePlace.fromJson(Map<String, dynamic> json) => _$ServicePlaceFromJson(json);

@override final  String id;
@override@JsonKey(name: 'clinic_name') final  String name;
@override@JsonKey(name: 'service_type') final  String type;
@override final  String? address;
@override final  String? contactNumber;
@override final  double? latitude;
@override final  double? longitude;
@override final  double? rating;
@override@JsonKey(name: 'emergency_supported') final  bool emergencySupported;

/// Create a copy of ServicePlace
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServicePlaceCopyWith<_ServicePlace> get copyWith => __$ServicePlaceCopyWithImpl<_ServicePlace>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServicePlaceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicePlace&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.address, address) || other.address == address)&&(identical(other.contactNumber, contactNumber) || other.contactNumber == contactNumber)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.emergencySupported, emergencySupported) || other.emergencySupported == emergencySupported));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,address,contactNumber,latitude,longitude,rating,emergencySupported);

@override
String toString() {
  return 'ServicePlace(id: $id, name: $name, type: $type, address: $address, contactNumber: $contactNumber, latitude: $latitude, longitude: $longitude, rating: $rating, emergencySupported: $emergencySupported)';
}


}

/// @nodoc
abstract mixin class _$ServicePlaceCopyWith<$Res> implements $ServicePlaceCopyWith<$Res> {
  factory _$ServicePlaceCopyWith(_ServicePlace value, $Res Function(_ServicePlace) _then) = __$ServicePlaceCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'clinic_name') String name,@JsonKey(name: 'service_type') String type, String? address, String? contactNumber, double? latitude, double? longitude, double? rating,@JsonKey(name: 'emergency_supported') bool emergencySupported
});




}
/// @nodoc
class __$ServicePlaceCopyWithImpl<$Res>
    implements _$ServicePlaceCopyWith<$Res> {
  __$ServicePlaceCopyWithImpl(this._self, this._then);

  final _ServicePlace _self;
  final $Res Function(_ServicePlace) _then;

/// Create a copy of ServicePlace
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? address = freezed,Object? contactNumber = freezed,Object? latitude = freezed,Object? longitude = freezed,Object? rating = freezed,Object? emergencySupported = null,}) {
  return _then(_ServicePlace(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,contactNumber: freezed == contactNumber ? _self.contactNumber : contactNumber // ignore: cast_nullable_to_non_nullable
as String?,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,emergencySupported: null == emergencySupported ? _self.emergencySupported : emergencySupported // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
