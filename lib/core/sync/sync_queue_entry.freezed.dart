// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync_queue_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SyncQueueEntry {

 String get id;@JsonKey(name: 'table_name') String get tableName;@JsonKey(name: 'remote_id') String? get remoteId; Map<String, dynamic> get payload; String get status;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of SyncQueueEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncQueueEntryCopyWith<SyncQueueEntry> get copyWith => _$SyncQueueEntryCopyWithImpl<SyncQueueEntry>(this as SyncQueueEntry, _$identity);

  /// Serializes this SyncQueueEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncQueueEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.tableName, tableName) || other.tableName == tableName)&&(identical(other.remoteId, remoteId) || other.remoteId == remoteId)&&const DeepCollectionEquality().equals(other.payload, payload)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tableName,remoteId,const DeepCollectionEquality().hash(payload),status,createdAt);

@override
String toString() {
  return 'SyncQueueEntry(id: $id, tableName: $tableName, remoteId: $remoteId, payload: $payload, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SyncQueueEntryCopyWith<$Res>  {
  factory $SyncQueueEntryCopyWith(SyncQueueEntry value, $Res Function(SyncQueueEntry) _then) = _$SyncQueueEntryCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'table_name') String tableName,@JsonKey(name: 'remote_id') String? remoteId, Map<String, dynamic> payload, String status,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$SyncQueueEntryCopyWithImpl<$Res>
    implements $SyncQueueEntryCopyWith<$Res> {
  _$SyncQueueEntryCopyWithImpl(this._self, this._then);

  final SyncQueueEntry _self;
  final $Res Function(SyncQueueEntry) _then;

/// Create a copy of SyncQueueEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tableName = null,Object? remoteId = freezed,Object? payload = null,Object? status = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tableName: null == tableName ? _self.tableName : tableName // ignore: cast_nullable_to_non_nullable
as String,remoteId: freezed == remoteId ? _self.remoteId : remoteId // ignore: cast_nullable_to_non_nullable
as String?,payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncQueueEntry].
extension SyncQueueEntryPatterns on SyncQueueEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncQueueEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncQueueEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncQueueEntry value)  $default,){
final _that = this;
switch (_that) {
case _SyncQueueEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncQueueEntry value)?  $default,){
final _that = this;
switch (_that) {
case _SyncQueueEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'table_name')  String tableName, @JsonKey(name: 'remote_id')  String? remoteId,  Map<String, dynamic> payload,  String status, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncQueueEntry() when $default != null:
return $default(_that.id,_that.tableName,_that.remoteId,_that.payload,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'table_name')  String tableName, @JsonKey(name: 'remote_id')  String? remoteId,  Map<String, dynamic> payload,  String status, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SyncQueueEntry():
return $default(_that.id,_that.tableName,_that.remoteId,_that.payload,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'table_name')  String tableName, @JsonKey(name: 'remote_id')  String? remoteId,  Map<String, dynamic> payload,  String status, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SyncQueueEntry() when $default != null:
return $default(_that.id,_that.tableName,_that.remoteId,_that.payload,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncQueueEntry implements SyncQueueEntry {
  const _SyncQueueEntry({required this.id, @JsonKey(name: 'table_name') required this.tableName, @JsonKey(name: 'remote_id') this.remoteId, required final  Map<String, dynamic> payload, required this.status, @JsonKey(name: 'created_at') required this.createdAt}): _payload = payload;
  factory _SyncQueueEntry.fromJson(Map<String, dynamic> json) => _$SyncQueueEntryFromJson(json);

@override final  String id;
@override@JsonKey(name: 'table_name') final  String tableName;
@override@JsonKey(name: 'remote_id') final  String? remoteId;
 final  Map<String, dynamic> _payload;
@override Map<String, dynamic> get payload {
  if (_payload is EqualUnmodifiableMapView) return _payload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_payload);
}

@override final  String status;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of SyncQueueEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncQueueEntryCopyWith<_SyncQueueEntry> get copyWith => __$SyncQueueEntryCopyWithImpl<_SyncQueueEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncQueueEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncQueueEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.tableName, tableName) || other.tableName == tableName)&&(identical(other.remoteId, remoteId) || other.remoteId == remoteId)&&const DeepCollectionEquality().equals(other._payload, _payload)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tableName,remoteId,const DeepCollectionEquality().hash(_payload),status,createdAt);

@override
String toString() {
  return 'SyncQueueEntry(id: $id, tableName: $tableName, remoteId: $remoteId, payload: $payload, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SyncQueueEntryCopyWith<$Res> implements $SyncQueueEntryCopyWith<$Res> {
  factory _$SyncQueueEntryCopyWith(_SyncQueueEntry value, $Res Function(_SyncQueueEntry) _then) = __$SyncQueueEntryCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'table_name') String tableName,@JsonKey(name: 'remote_id') String? remoteId, Map<String, dynamic> payload, String status,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$SyncQueueEntryCopyWithImpl<$Res>
    implements _$SyncQueueEntryCopyWith<$Res> {
  __$SyncQueueEntryCopyWithImpl(this._self, this._then);

  final _SyncQueueEntry _self;
  final $Res Function(_SyncQueueEntry) _then;

/// Create a copy of SyncQueueEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tableName = null,Object? remoteId = freezed,Object? payload = null,Object? status = null,Object? createdAt = null,}) {
  return _then(_SyncQueueEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tableName: null == tableName ? _self.tableName : tableName // ignore: cast_nullable_to_non_nullable
as String,remoteId: freezed == remoteId ? _self.remoteId : remoteId // ignore: cast_nullable_to_non_nullable
as String?,payload: null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
