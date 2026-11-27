// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'behavior_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BehaviorLog {

 String get id;@JsonKey(name: 'pet_id') String get petId;@JsonKey(name: 'activity_type') String get activityType; Map<String, dynamic> get details;@JsonKey(name: 'logged_at') DateTime get loggedAt;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'sync_status') SyncStatus get syncStatus;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;
/// Create a copy of BehaviorLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BehaviorLogCopyWith<BehaviorLog> get copyWith => _$BehaviorLogCopyWithImpl<BehaviorLog>(this as BehaviorLog, _$identity);

  /// Serializes this BehaviorLog to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BehaviorLog&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.activityType, activityType) || other.activityType == activityType)&&const DeepCollectionEquality().equals(other.details, details)&&(identical(other.loggedAt, loggedAt) || other.loggedAt == loggedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,activityType,const DeepCollectionEquality().hash(details),loggedAt,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'BehaviorLog(id: $id, petId: $petId, activityType: $activityType, details: $details, loggedAt: $loggedAt, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class $BehaviorLogCopyWith<$Res>  {
  factory $BehaviorLogCopyWith(BehaviorLog value, $Res Function(BehaviorLog) _then) = _$BehaviorLogCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId,@JsonKey(name: 'activity_type') String activityType, Map<String, dynamic> details,@JsonKey(name: 'logged_at') DateTime loggedAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class _$BehaviorLogCopyWithImpl<$Res>
    implements $BehaviorLogCopyWith<$Res> {
  _$BehaviorLogCopyWithImpl(this._self, this._then);

  final BehaviorLog _self;
  final $Res Function(BehaviorLog) _then;

/// Create a copy of BehaviorLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? petId = null,Object? activityType = null,Object? details = null,Object? loggedAt = null,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,activityType: null == activityType ? _self.activityType : activityType // ignore: cast_nullable_to_non_nullable
as String,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,loggedAt: null == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [BehaviorLog].
extension BehaviorLogPatterns on BehaviorLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BehaviorLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BehaviorLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BehaviorLog value)  $default,){
final _that = this;
switch (_that) {
case _BehaviorLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BehaviorLog value)?  $default,){
final _that = this;
switch (_that) {
case _BehaviorLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'activity_type')  String activityType,  Map<String, dynamic> details, @JsonKey(name: 'logged_at')  DateTime loggedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BehaviorLog() when $default != null:
return $default(_that.id,_that.petId,_that.activityType,_that.details,_that.loggedAt,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'activity_type')  String activityType,  Map<String, dynamic> details, @JsonKey(name: 'logged_at')  DateTime loggedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)  $default,) {final _that = this;
switch (_that) {
case _BehaviorLog():
return $default(_that.id,_that.petId,_that.activityType,_that.details,_that.loggedAt,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'activity_type')  String activityType,  Map<String, dynamic> details, @JsonKey(name: 'logged_at')  DateTime loggedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,) {final _that = this;
switch (_that) {
case _BehaviorLog() when $default != null:
return $default(_that.id,_that.petId,_that.activityType,_that.details,_that.loggedAt,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BehaviorLog implements BehaviorLog {
  const _BehaviorLog({required this.id, @JsonKey(name: 'pet_id') required this.petId, @JsonKey(name: 'activity_type') required this.activityType, required final  Map<String, dynamic> details, @JsonKey(name: 'logged_at') required this.loggedAt, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'sync_status') required this.syncStatus, @JsonKey(name: 'deleted_at') this.deletedAt}): _details = details;
  factory _BehaviorLog.fromJson(Map<String, dynamic> json) => _$BehaviorLogFromJson(json);

@override final  String id;
@override@JsonKey(name: 'pet_id') final  String petId;
@override@JsonKey(name: 'activity_type') final  String activityType;
 final  Map<String, dynamic> _details;
@override Map<String, dynamic> get details {
  if (_details is EqualUnmodifiableMapView) return _details;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_details);
}

@override@JsonKey(name: 'logged_at') final  DateTime loggedAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'sync_status') final  SyncStatus syncStatus;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;

/// Create a copy of BehaviorLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BehaviorLogCopyWith<_BehaviorLog> get copyWith => __$BehaviorLogCopyWithImpl<_BehaviorLog>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BehaviorLogToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BehaviorLog&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.activityType, activityType) || other.activityType == activityType)&&const DeepCollectionEquality().equals(other._details, _details)&&(identical(other.loggedAt, loggedAt) || other.loggedAt == loggedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,activityType,const DeepCollectionEquality().hash(_details),loggedAt,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'BehaviorLog(id: $id, petId: $petId, activityType: $activityType, details: $details, loggedAt: $loggedAt, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class _$BehaviorLogCopyWith<$Res> implements $BehaviorLogCopyWith<$Res> {
  factory _$BehaviorLogCopyWith(_BehaviorLog value, $Res Function(_BehaviorLog) _then) = __$BehaviorLogCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId,@JsonKey(name: 'activity_type') String activityType, Map<String, dynamic> details,@JsonKey(name: 'logged_at') DateTime loggedAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class __$BehaviorLogCopyWithImpl<$Res>
    implements _$BehaviorLogCopyWith<$Res> {
  __$BehaviorLogCopyWithImpl(this._self, this._then);

  final _BehaviorLog _self;
  final $Res Function(_BehaviorLog) _then;

/// Create a copy of BehaviorLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? petId = null,Object? activityType = null,Object? details = null,Object? loggedAt = null,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_BehaviorLog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,activityType: null == activityType ? _self.activityType : activityType // ignore: cast_nullable_to_non_nullable
as String,details: null == details ? _self._details : details // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,loggedAt: null == loggedAt ? _self.loggedAt : loggedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
