// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pet_call_sound.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PetCallSound {

 String get id;@JsonKey(name: 'pet_id') String get petId; String get name;@JsonKey(name: 'local_path') String get localPath;@JsonKey(name: 'mime_type') String get mimeType;@JsonKey(name: 'duration_ms') int? get durationMs;@JsonKey(name: 'is_favorite') bool get isFavorite;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'sync_status') SyncStatus get syncStatus;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;
/// Create a copy of PetCallSound
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PetCallSoundCopyWith<PetCallSound> get copyWith => _$PetCallSoundCopyWithImpl<PetCallSound>(this as PetCallSound, _$identity);

  /// Serializes this PetCallSound to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PetCallSound&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.name, name) || other.name == name)&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,name,localPath,mimeType,durationMs,isFavorite,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'PetCallSound(id: $id, petId: $petId, name: $name, localPath: $localPath, mimeType: $mimeType, durationMs: $durationMs, isFavorite: $isFavorite, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class $PetCallSoundCopyWith<$Res>  {
  factory $PetCallSoundCopyWith(PetCallSound value, $Res Function(PetCallSound) _then) = _$PetCallSoundCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId, String name,@JsonKey(name: 'local_path') String localPath,@JsonKey(name: 'mime_type') String mimeType,@JsonKey(name: 'duration_ms') int? durationMs,@JsonKey(name: 'is_favorite') bool isFavorite,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class _$PetCallSoundCopyWithImpl<$Res>
    implements $PetCallSoundCopyWith<$Res> {
  _$PetCallSoundCopyWithImpl(this._self, this._then);

  final PetCallSound _self;
  final $Res Function(PetCallSound) _then;

/// Create a copy of PetCallSound
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? petId = null,Object? name = null,Object? localPath = null,Object? mimeType = null,Object? durationMs = freezed,Object? isFavorite = null,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,localPath: null == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PetCallSound].
extension PetCallSoundPatterns on PetCallSound {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PetCallSound value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PetCallSound() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PetCallSound value)  $default,){
final _that = this;
switch (_that) {
case _PetCallSound():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PetCallSound value)?  $default,){
final _that = this;
switch (_that) {
case _PetCallSound() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId,  String name, @JsonKey(name: 'local_path')  String localPath, @JsonKey(name: 'mime_type')  String mimeType, @JsonKey(name: 'duration_ms')  int? durationMs, @JsonKey(name: 'is_favorite')  bool isFavorite, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PetCallSound() when $default != null:
return $default(_that.id,_that.petId,_that.name,_that.localPath,_that.mimeType,_that.durationMs,_that.isFavorite,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId,  String name, @JsonKey(name: 'local_path')  String localPath, @JsonKey(name: 'mime_type')  String mimeType, @JsonKey(name: 'duration_ms')  int? durationMs, @JsonKey(name: 'is_favorite')  bool isFavorite, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)  $default,) {final _that = this;
switch (_that) {
case _PetCallSound():
return $default(_that.id,_that.petId,_that.name,_that.localPath,_that.mimeType,_that.durationMs,_that.isFavorite,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'pet_id')  String petId,  String name, @JsonKey(name: 'local_path')  String localPath, @JsonKey(name: 'mime_type')  String mimeType, @JsonKey(name: 'duration_ms')  int? durationMs, @JsonKey(name: 'is_favorite')  bool isFavorite, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,) {final _that = this;
switch (_that) {
case _PetCallSound() when $default != null:
return $default(_that.id,_that.petId,_that.name,_that.localPath,_that.mimeType,_that.durationMs,_that.isFavorite,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PetCallSound implements PetCallSound {
  const _PetCallSound({required this.id, @JsonKey(name: 'pet_id') required this.petId, required this.name, @JsonKey(name: 'local_path') required this.localPath, @JsonKey(name: 'mime_type') required this.mimeType, @JsonKey(name: 'duration_ms') this.durationMs, @JsonKey(name: 'is_favorite') required this.isFavorite, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'sync_status') required this.syncStatus, @JsonKey(name: 'deleted_at') this.deletedAt});
  factory _PetCallSound.fromJson(Map<String, dynamic> json) => _$PetCallSoundFromJson(json);

@override final  String id;
@override@JsonKey(name: 'pet_id') final  String petId;
@override final  String name;
@override@JsonKey(name: 'local_path') final  String localPath;
@override@JsonKey(name: 'mime_type') final  String mimeType;
@override@JsonKey(name: 'duration_ms') final  int? durationMs;
@override@JsonKey(name: 'is_favorite') final  bool isFavorite;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'sync_status') final  SyncStatus syncStatus;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;

/// Create a copy of PetCallSound
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PetCallSoundCopyWith<_PetCallSound> get copyWith => __$PetCallSoundCopyWithImpl<_PetCallSound>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PetCallSoundToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PetCallSound&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.name, name) || other.name == name)&&(identical(other.localPath, localPath) || other.localPath == localPath)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,name,localPath,mimeType,durationMs,isFavorite,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'PetCallSound(id: $id, petId: $petId, name: $name, localPath: $localPath, mimeType: $mimeType, durationMs: $durationMs, isFavorite: $isFavorite, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class _$PetCallSoundCopyWith<$Res> implements $PetCallSoundCopyWith<$Res> {
  factory _$PetCallSoundCopyWith(_PetCallSound value, $Res Function(_PetCallSound) _then) = __$PetCallSoundCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId, String name,@JsonKey(name: 'local_path') String localPath,@JsonKey(name: 'mime_type') String mimeType,@JsonKey(name: 'duration_ms') int? durationMs,@JsonKey(name: 'is_favorite') bool isFavorite,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class __$PetCallSoundCopyWithImpl<$Res>
    implements _$PetCallSoundCopyWith<$Res> {
  __$PetCallSoundCopyWithImpl(this._self, this._then);

  final _PetCallSound _self;
  final $Res Function(_PetCallSound) _then;

/// Create a copy of PetCallSound
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? petId = null,Object? name = null,Object? localPath = null,Object? mimeType = null,Object? durationMs = freezed,Object? isFavorite = null,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_PetCallSound(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,localPath: null == localPath ? _self.localPath : localPath // ignore: cast_nullable_to_non_nullable
as String,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,durationMs: freezed == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int?,isFavorite: null == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
