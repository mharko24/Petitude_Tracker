// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'health_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HealthRecord {

 String get id;@JsonKey(name: 'pet_id') String get petId;@JsonKey(name: 'record_type') String get recordType; String get description;@JsonKey(name: 'doctor_notes') String? get doctorNotes;@JsonKey(name: 'record_date') DateTime? get recordDate;@JsonKey(name: 'attachment_url') String? get attachmentUrl;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'sync_status') SyncStatus get syncStatus;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;
/// Create a copy of HealthRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HealthRecordCopyWith<HealthRecord> get copyWith => _$HealthRecordCopyWithImpl<HealthRecord>(this as HealthRecord, _$identity);

  /// Serializes this HealthRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HealthRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.recordType, recordType) || other.recordType == recordType)&&(identical(other.description, description) || other.description == description)&&(identical(other.doctorNotes, doctorNotes) || other.doctorNotes == doctorNotes)&&(identical(other.recordDate, recordDate) || other.recordDate == recordDate)&&(identical(other.attachmentUrl, attachmentUrl) || other.attachmentUrl == attachmentUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,recordType,description,doctorNotes,recordDate,attachmentUrl,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'HealthRecord(id: $id, petId: $petId, recordType: $recordType, description: $description, doctorNotes: $doctorNotes, recordDate: $recordDate, attachmentUrl: $attachmentUrl, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class $HealthRecordCopyWith<$Res>  {
  factory $HealthRecordCopyWith(HealthRecord value, $Res Function(HealthRecord) _then) = _$HealthRecordCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId,@JsonKey(name: 'record_type') String recordType, String description,@JsonKey(name: 'doctor_notes') String? doctorNotes,@JsonKey(name: 'record_date') DateTime? recordDate,@JsonKey(name: 'attachment_url') String? attachmentUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class _$HealthRecordCopyWithImpl<$Res>
    implements $HealthRecordCopyWith<$Res> {
  _$HealthRecordCopyWithImpl(this._self, this._then);

  final HealthRecord _self;
  final $Res Function(HealthRecord) _then;

/// Create a copy of HealthRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? petId = null,Object? recordType = null,Object? description = null,Object? doctorNotes = freezed,Object? recordDate = freezed,Object? attachmentUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,recordType: null == recordType ? _self.recordType : recordType // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,doctorNotes: freezed == doctorNotes ? _self.doctorNotes : doctorNotes // ignore: cast_nullable_to_non_nullable
as String?,recordDate: freezed == recordDate ? _self.recordDate : recordDate // ignore: cast_nullable_to_non_nullable
as DateTime?,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [HealthRecord].
extension HealthRecordPatterns on HealthRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HealthRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HealthRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HealthRecord value)  $default,){
final _that = this;
switch (_that) {
case _HealthRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HealthRecord value)?  $default,){
final _that = this;
switch (_that) {
case _HealthRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'record_type')  String recordType,  String description, @JsonKey(name: 'doctor_notes')  String? doctorNotes, @JsonKey(name: 'record_date')  DateTime? recordDate, @JsonKey(name: 'attachment_url')  String? attachmentUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HealthRecord() when $default != null:
return $default(_that.id,_that.petId,_that.recordType,_that.description,_that.doctorNotes,_that.recordDate,_that.attachmentUrl,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'record_type')  String recordType,  String description, @JsonKey(name: 'doctor_notes')  String? doctorNotes, @JsonKey(name: 'record_date')  DateTime? recordDate, @JsonKey(name: 'attachment_url')  String? attachmentUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)  $default,) {final _that = this;
switch (_that) {
case _HealthRecord():
return $default(_that.id,_that.petId,_that.recordType,_that.description,_that.doctorNotes,_that.recordDate,_that.attachmentUrl,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'record_type')  String recordType,  String description, @JsonKey(name: 'doctor_notes')  String? doctorNotes, @JsonKey(name: 'record_date')  DateTime? recordDate, @JsonKey(name: 'attachment_url')  String? attachmentUrl, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,) {final _that = this;
switch (_that) {
case _HealthRecord() when $default != null:
return $default(_that.id,_that.petId,_that.recordType,_that.description,_that.doctorNotes,_that.recordDate,_that.attachmentUrl,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HealthRecord implements HealthRecord {
  const _HealthRecord({required this.id, @JsonKey(name: 'pet_id') required this.petId, @JsonKey(name: 'record_type') required this.recordType, required this.description, @JsonKey(name: 'doctor_notes') this.doctorNotes, @JsonKey(name: 'record_date') this.recordDate, @JsonKey(name: 'attachment_url') this.attachmentUrl, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'sync_status') required this.syncStatus, @JsonKey(name: 'deleted_at') this.deletedAt});
  factory _HealthRecord.fromJson(Map<String, dynamic> json) => _$HealthRecordFromJson(json);

@override final  String id;
@override@JsonKey(name: 'pet_id') final  String petId;
@override@JsonKey(name: 'record_type') final  String recordType;
@override final  String description;
@override@JsonKey(name: 'doctor_notes') final  String? doctorNotes;
@override@JsonKey(name: 'record_date') final  DateTime? recordDate;
@override@JsonKey(name: 'attachment_url') final  String? attachmentUrl;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'sync_status') final  SyncStatus syncStatus;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;

/// Create a copy of HealthRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HealthRecordCopyWith<_HealthRecord> get copyWith => __$HealthRecordCopyWithImpl<_HealthRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HealthRecordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HealthRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.recordType, recordType) || other.recordType == recordType)&&(identical(other.description, description) || other.description == description)&&(identical(other.doctorNotes, doctorNotes) || other.doctorNotes == doctorNotes)&&(identical(other.recordDate, recordDate) || other.recordDate == recordDate)&&(identical(other.attachmentUrl, attachmentUrl) || other.attachmentUrl == attachmentUrl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,recordType,description,doctorNotes,recordDate,attachmentUrl,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'HealthRecord(id: $id, petId: $petId, recordType: $recordType, description: $description, doctorNotes: $doctorNotes, recordDate: $recordDate, attachmentUrl: $attachmentUrl, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class _$HealthRecordCopyWith<$Res> implements $HealthRecordCopyWith<$Res> {
  factory _$HealthRecordCopyWith(_HealthRecord value, $Res Function(_HealthRecord) _then) = __$HealthRecordCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId,@JsonKey(name: 'record_type') String recordType, String description,@JsonKey(name: 'doctor_notes') String? doctorNotes,@JsonKey(name: 'record_date') DateTime? recordDate,@JsonKey(name: 'attachment_url') String? attachmentUrl,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class __$HealthRecordCopyWithImpl<$Res>
    implements _$HealthRecordCopyWith<$Res> {
  __$HealthRecordCopyWithImpl(this._self, this._then);

  final _HealthRecord _self;
  final $Res Function(_HealthRecord) _then;

/// Create a copy of HealthRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? petId = null,Object? recordType = null,Object? description = null,Object? doctorNotes = freezed,Object? recordDate = freezed,Object? attachmentUrl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_HealthRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,recordType: null == recordType ? _self.recordType : recordType // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,doctorNotes: freezed == doctorNotes ? _self.doctorNotes : doctorNotes // ignore: cast_nullable_to_non_nullable
as String?,recordDate: freezed == recordDate ? _self.recordDate : recordDate // ignore: cast_nullable_to_non_nullable
as DateTime?,attachmentUrl: freezed == attachmentUrl ? _self.attachmentUrl : attachmentUrl // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$Vaccination {

 String get id;@JsonKey(name: 'pet_id') String get petId;@JsonKey(name: 'vaccine_name') String get vaccineName; String get status;@JsonKey(name: 'date_administered') DateTime? get dateAdministered;@JsonKey(name: 'next_due_date') DateTime? get nextDueDate;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'sync_status') SyncStatus get syncStatus;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;
/// Create a copy of Vaccination
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VaccinationCopyWith<Vaccination> get copyWith => _$VaccinationCopyWithImpl<Vaccination>(this as Vaccination, _$identity);

  /// Serializes this Vaccination to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Vaccination&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.vaccineName, vaccineName) || other.vaccineName == vaccineName)&&(identical(other.status, status) || other.status == status)&&(identical(other.dateAdministered, dateAdministered) || other.dateAdministered == dateAdministered)&&(identical(other.nextDueDate, nextDueDate) || other.nextDueDate == nextDueDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,vaccineName,status,dateAdministered,nextDueDate,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'Vaccination(id: $id, petId: $petId, vaccineName: $vaccineName, status: $status, dateAdministered: $dateAdministered, nextDueDate: $nextDueDate, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class $VaccinationCopyWith<$Res>  {
  factory $VaccinationCopyWith(Vaccination value, $Res Function(Vaccination) _then) = _$VaccinationCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId,@JsonKey(name: 'vaccine_name') String vaccineName, String status,@JsonKey(name: 'date_administered') DateTime? dateAdministered,@JsonKey(name: 'next_due_date') DateTime? nextDueDate,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class _$VaccinationCopyWithImpl<$Res>
    implements $VaccinationCopyWith<$Res> {
  _$VaccinationCopyWithImpl(this._self, this._then);

  final Vaccination _self;
  final $Res Function(Vaccination) _then;

/// Create a copy of Vaccination
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? petId = null,Object? vaccineName = null,Object? status = null,Object? dateAdministered = freezed,Object? nextDueDate = freezed,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,vaccineName: null == vaccineName ? _self.vaccineName : vaccineName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dateAdministered: freezed == dateAdministered ? _self.dateAdministered : dateAdministered // ignore: cast_nullable_to_non_nullable
as DateTime?,nextDueDate: freezed == nextDueDate ? _self.nextDueDate : nextDueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Vaccination].
extension VaccinationPatterns on Vaccination {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Vaccination value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Vaccination() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Vaccination value)  $default,){
final _that = this;
switch (_that) {
case _Vaccination():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Vaccination value)?  $default,){
final _that = this;
switch (_that) {
case _Vaccination() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'vaccine_name')  String vaccineName,  String status, @JsonKey(name: 'date_administered')  DateTime? dateAdministered, @JsonKey(name: 'next_due_date')  DateTime? nextDueDate, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Vaccination() when $default != null:
return $default(_that.id,_that.petId,_that.vaccineName,_that.status,_that.dateAdministered,_that.nextDueDate,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'vaccine_name')  String vaccineName,  String status, @JsonKey(name: 'date_administered')  DateTime? dateAdministered, @JsonKey(name: 'next_due_date')  DateTime? nextDueDate, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)  $default,) {final _that = this;
switch (_that) {
case _Vaccination():
return $default(_that.id,_that.petId,_that.vaccineName,_that.status,_that.dateAdministered,_that.nextDueDate,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'vaccine_name')  String vaccineName,  String status, @JsonKey(name: 'date_administered')  DateTime? dateAdministered, @JsonKey(name: 'next_due_date')  DateTime? nextDueDate, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,) {final _that = this;
switch (_that) {
case _Vaccination() when $default != null:
return $default(_that.id,_that.petId,_that.vaccineName,_that.status,_that.dateAdministered,_that.nextDueDate,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Vaccination implements Vaccination {
  const _Vaccination({required this.id, @JsonKey(name: 'pet_id') required this.petId, @JsonKey(name: 'vaccine_name') required this.vaccineName, required this.status, @JsonKey(name: 'date_administered') this.dateAdministered, @JsonKey(name: 'next_due_date') this.nextDueDate, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'sync_status') required this.syncStatus, @JsonKey(name: 'deleted_at') this.deletedAt});
  factory _Vaccination.fromJson(Map<String, dynamic> json) => _$VaccinationFromJson(json);

@override final  String id;
@override@JsonKey(name: 'pet_id') final  String petId;
@override@JsonKey(name: 'vaccine_name') final  String vaccineName;
@override final  String status;
@override@JsonKey(name: 'date_administered') final  DateTime? dateAdministered;
@override@JsonKey(name: 'next_due_date') final  DateTime? nextDueDate;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'sync_status') final  SyncStatus syncStatus;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;

/// Create a copy of Vaccination
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VaccinationCopyWith<_Vaccination> get copyWith => __$VaccinationCopyWithImpl<_Vaccination>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VaccinationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Vaccination&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.vaccineName, vaccineName) || other.vaccineName == vaccineName)&&(identical(other.status, status) || other.status == status)&&(identical(other.dateAdministered, dateAdministered) || other.dateAdministered == dateAdministered)&&(identical(other.nextDueDate, nextDueDate) || other.nextDueDate == nextDueDate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,vaccineName,status,dateAdministered,nextDueDate,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'Vaccination(id: $id, petId: $petId, vaccineName: $vaccineName, status: $status, dateAdministered: $dateAdministered, nextDueDate: $nextDueDate, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class _$VaccinationCopyWith<$Res> implements $VaccinationCopyWith<$Res> {
  factory _$VaccinationCopyWith(_Vaccination value, $Res Function(_Vaccination) _then) = __$VaccinationCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId,@JsonKey(name: 'vaccine_name') String vaccineName, String status,@JsonKey(name: 'date_administered') DateTime? dateAdministered,@JsonKey(name: 'next_due_date') DateTime? nextDueDate,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class __$VaccinationCopyWithImpl<$Res>
    implements _$VaccinationCopyWith<$Res> {
  __$VaccinationCopyWithImpl(this._self, this._then);

  final _Vaccination _self;
  final $Res Function(_Vaccination) _then;

/// Create a copy of Vaccination
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? petId = null,Object? vaccineName = null,Object? status = null,Object? dateAdministered = freezed,Object? nextDueDate = freezed,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_Vaccination(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,vaccineName: null == vaccineName ? _self.vaccineName : vaccineName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,dateAdministered: freezed == dateAdministered ? _self.dateAdministered : dateAdministered // ignore: cast_nullable_to_non_nullable
as DateTime?,nextDueDate: freezed == nextDueDate ? _self.nextDueDate : nextDueDate // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$Medication {

 String get id;@JsonKey(name: 'pet_id') String get petId;@JsonKey(name: 'medicine_name') String get medicineName; String get dosage; String get frequency;@JsonKey(name: 'start_date') DateTime? get startDate;@JsonKey(name: 'end_date') DateTime? get endDate; String? get notes;@JsonKey(name: 'reminder_enabled') bool get reminderEnabled;@JsonKey(name: 'reminder_times') List<String> get reminderTimes;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'sync_status') SyncStatus get syncStatus;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;
/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedicationCopyWith<Medication> get copyWith => _$MedicationCopyWithImpl<Medication>(this as Medication, _$identity);

  /// Serializes this Medication to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Medication&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.medicineName, medicineName) || other.medicineName == medicineName)&&(identical(other.dosage, dosage) || other.dosage == dosage)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.reminderEnabled, reminderEnabled) || other.reminderEnabled == reminderEnabled)&&const DeepCollectionEquality().equals(other.reminderTimes, reminderTimes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,medicineName,dosage,frequency,startDate,endDate,notes,reminderEnabled,const DeepCollectionEquality().hash(reminderTimes),createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'Medication(id: $id, petId: $petId, medicineName: $medicineName, dosage: $dosage, frequency: $frequency, startDate: $startDate, endDate: $endDate, notes: $notes, reminderEnabled: $reminderEnabled, reminderTimes: $reminderTimes, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class $MedicationCopyWith<$Res>  {
  factory $MedicationCopyWith(Medication value, $Res Function(Medication) _then) = _$MedicationCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId,@JsonKey(name: 'medicine_name') String medicineName, String dosage, String frequency,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'end_date') DateTime? endDate, String? notes,@JsonKey(name: 'reminder_enabled') bool reminderEnabled,@JsonKey(name: 'reminder_times') List<String> reminderTimes,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class _$MedicationCopyWithImpl<$Res>
    implements $MedicationCopyWith<$Res> {
  _$MedicationCopyWithImpl(this._self, this._then);

  final Medication _self;
  final $Res Function(Medication) _then;

/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? petId = null,Object? medicineName = null,Object? dosage = null,Object? frequency = null,Object? startDate = freezed,Object? endDate = freezed,Object? notes = freezed,Object? reminderEnabled = null,Object? reminderTimes = null,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,medicineName: null == medicineName ? _self.medicineName : medicineName // ignore: cast_nullable_to_non_nullable
as String,dosage: null == dosage ? _self.dosage : dosage // ignore: cast_nullable_to_non_nullable
as String,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderTimes: null == reminderTimes ? _self.reminderTimes : reminderTimes // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Medication].
extension MedicationPatterns on Medication {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Medication value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Medication() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Medication value)  $default,){
final _that = this;
switch (_that) {
case _Medication():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Medication value)?  $default,){
final _that = this;
switch (_that) {
case _Medication() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'medicine_name')  String medicineName,  String dosage,  String frequency, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'end_date')  DateTime? endDate,  String? notes, @JsonKey(name: 'reminder_enabled')  bool reminderEnabled, @JsonKey(name: 'reminder_times')  List<String> reminderTimes, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Medication() when $default != null:
return $default(_that.id,_that.petId,_that.medicineName,_that.dosage,_that.frequency,_that.startDate,_that.endDate,_that.notes,_that.reminderEnabled,_that.reminderTimes,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'medicine_name')  String medicineName,  String dosage,  String frequency, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'end_date')  DateTime? endDate,  String? notes, @JsonKey(name: 'reminder_enabled')  bool reminderEnabled, @JsonKey(name: 'reminder_times')  List<String> reminderTimes, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)  $default,) {final _that = this;
switch (_that) {
case _Medication():
return $default(_that.id,_that.petId,_that.medicineName,_that.dosage,_that.frequency,_that.startDate,_that.endDate,_that.notes,_that.reminderEnabled,_that.reminderTimes,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'pet_id')  String petId, @JsonKey(name: 'medicine_name')  String medicineName,  String dosage,  String frequency, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'end_date')  DateTime? endDate,  String? notes, @JsonKey(name: 'reminder_enabled')  bool reminderEnabled, @JsonKey(name: 'reminder_times')  List<String> reminderTimes, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,) {final _that = this;
switch (_that) {
case _Medication() when $default != null:
return $default(_that.id,_that.petId,_that.medicineName,_that.dosage,_that.frequency,_that.startDate,_that.endDate,_that.notes,_that.reminderEnabled,_that.reminderTimes,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Medication implements Medication {
  const _Medication({required this.id, @JsonKey(name: 'pet_id') required this.petId, @JsonKey(name: 'medicine_name') required this.medicineName, required this.dosage, required this.frequency, @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'end_date') this.endDate, this.notes, @JsonKey(name: 'reminder_enabled') required this.reminderEnabled, @JsonKey(name: 'reminder_times') required final  List<String> reminderTimes, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'sync_status') required this.syncStatus, @JsonKey(name: 'deleted_at') this.deletedAt}): _reminderTimes = reminderTimes;
  factory _Medication.fromJson(Map<String, dynamic> json) => _$MedicationFromJson(json);

@override final  String id;
@override@JsonKey(name: 'pet_id') final  String petId;
@override@JsonKey(name: 'medicine_name') final  String medicineName;
@override final  String dosage;
@override final  String frequency;
@override@JsonKey(name: 'start_date') final  DateTime? startDate;
@override@JsonKey(name: 'end_date') final  DateTime? endDate;
@override final  String? notes;
@override@JsonKey(name: 'reminder_enabled') final  bool reminderEnabled;
 final  List<String> _reminderTimes;
@override@JsonKey(name: 'reminder_times') List<String> get reminderTimes {
  if (_reminderTimes is EqualUnmodifiableListView) return _reminderTimes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminderTimes);
}

@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'sync_status') final  SyncStatus syncStatus;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;

/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MedicationCopyWith<_Medication> get copyWith => __$MedicationCopyWithImpl<_Medication>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MedicationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Medication&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.medicineName, medicineName) || other.medicineName == medicineName)&&(identical(other.dosage, dosage) || other.dosage == dosage)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.reminderEnabled, reminderEnabled) || other.reminderEnabled == reminderEnabled)&&const DeepCollectionEquality().equals(other._reminderTimes, _reminderTimes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,medicineName,dosage,frequency,startDate,endDate,notes,reminderEnabled,const DeepCollectionEquality().hash(_reminderTimes),createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'Medication(id: $id, petId: $petId, medicineName: $medicineName, dosage: $dosage, frequency: $frequency, startDate: $startDate, endDate: $endDate, notes: $notes, reminderEnabled: $reminderEnabled, reminderTimes: $reminderTimes, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class _$MedicationCopyWith<$Res> implements $MedicationCopyWith<$Res> {
  factory _$MedicationCopyWith(_Medication value, $Res Function(_Medication) _then) = __$MedicationCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId,@JsonKey(name: 'medicine_name') String medicineName, String dosage, String frequency,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'end_date') DateTime? endDate, String? notes,@JsonKey(name: 'reminder_enabled') bool reminderEnabled,@JsonKey(name: 'reminder_times') List<String> reminderTimes,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class __$MedicationCopyWithImpl<$Res>
    implements _$MedicationCopyWith<$Res> {
  __$MedicationCopyWithImpl(this._self, this._then);

  final _Medication _self;
  final $Res Function(_Medication) _then;

/// Create a copy of Medication
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? petId = null,Object? medicineName = null,Object? dosage = null,Object? frequency = null,Object? startDate = freezed,Object? endDate = freezed,Object? notes = freezed,Object? reminderEnabled = null,Object? reminderTimes = null,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_Medication(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,medicineName: null == medicineName ? _self.medicineName : medicineName // ignore: cast_nullable_to_non_nullable
as String,dosage: null == dosage ? _self.dosage : dosage // ignore: cast_nullable_to_non_nullable
as String,frequency: null == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,endDate: freezed == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderTimes: null == reminderTimes ? _self._reminderTimes : reminderTimes // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$WeightRecord {

 String get id;@JsonKey(name: 'pet_id') String get petId; double get weight;@JsonKey(name: 'record_date') DateTime? get recordDate; String? get notes;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;@JsonKey(name: 'sync_status') SyncStatus get syncStatus;@JsonKey(name: 'deleted_at') DateTime? get deletedAt;
/// Create a copy of WeightRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeightRecordCopyWith<WeightRecord> get copyWith => _$WeightRecordCopyWithImpl<WeightRecord>(this as WeightRecord, _$identity);

  /// Serializes this WeightRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeightRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.recordDate, recordDate) || other.recordDate == recordDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,weight,recordDate,notes,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'WeightRecord(id: $id, petId: $petId, weight: $weight, recordDate: $recordDate, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class $WeightRecordCopyWith<$Res>  {
  factory $WeightRecordCopyWith(WeightRecord value, $Res Function(WeightRecord) _then) = _$WeightRecordCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId, double weight,@JsonKey(name: 'record_date') DateTime? recordDate, String? notes,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class _$WeightRecordCopyWithImpl<$Res>
    implements $WeightRecordCopyWith<$Res> {
  _$WeightRecordCopyWithImpl(this._self, this._then);

  final WeightRecord _self;
  final $Res Function(WeightRecord) _then;

/// Create a copy of WeightRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? petId = null,Object? weight = null,Object? recordDate = freezed,Object? notes = freezed,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double,recordDate: freezed == recordDate ? _self.recordDate : recordDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WeightRecord].
extension WeightRecordPatterns on WeightRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeightRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeightRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeightRecord value)  $default,){
final _that = this;
switch (_that) {
case _WeightRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeightRecord value)?  $default,){
final _that = this;
switch (_that) {
case _WeightRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId,  double weight, @JsonKey(name: 'record_date')  DateTime? recordDate,  String? notes, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeightRecord() when $default != null:
return $default(_that.id,_that.petId,_that.weight,_that.recordDate,_that.notes,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'pet_id')  String petId,  double weight, @JsonKey(name: 'record_date')  DateTime? recordDate,  String? notes, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)  $default,) {final _that = this;
switch (_that) {
case _WeightRecord():
return $default(_that.id,_that.petId,_that.weight,_that.recordDate,_that.notes,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'pet_id')  String petId,  double weight, @JsonKey(name: 'record_date')  DateTime? recordDate,  String? notes, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt, @JsonKey(name: 'sync_status')  SyncStatus syncStatus, @JsonKey(name: 'deleted_at')  DateTime? deletedAt)?  $default,) {final _that = this;
switch (_that) {
case _WeightRecord() when $default != null:
return $default(_that.id,_that.petId,_that.weight,_that.recordDate,_that.notes,_that.createdAt,_that.updatedAt,_that.syncStatus,_that.deletedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeightRecord implements WeightRecord {
  const _WeightRecord({required this.id, @JsonKey(name: 'pet_id') required this.petId, required this.weight, @JsonKey(name: 'record_date') this.recordDate, this.notes, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, @JsonKey(name: 'sync_status') required this.syncStatus, @JsonKey(name: 'deleted_at') this.deletedAt});
  factory _WeightRecord.fromJson(Map<String, dynamic> json) => _$WeightRecordFromJson(json);

@override final  String id;
@override@JsonKey(name: 'pet_id') final  String petId;
@override final  double weight;
@override@JsonKey(name: 'record_date') final  DateTime? recordDate;
@override final  String? notes;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;
@override@JsonKey(name: 'sync_status') final  SyncStatus syncStatus;
@override@JsonKey(name: 'deleted_at') final  DateTime? deletedAt;

/// Create a copy of WeightRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeightRecordCopyWith<_WeightRecord> get copyWith => __$WeightRecordCopyWithImpl<_WeightRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeightRecordToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeightRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.petId, petId) || other.petId == petId)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.recordDate, recordDate) || other.recordDate == recordDate)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,petId,weight,recordDate,notes,createdAt,updatedAt,syncStatus,deletedAt);

@override
String toString() {
  return 'WeightRecord(id: $id, petId: $petId, weight: $weight, recordDate: $recordDate, notes: $notes, createdAt: $createdAt, updatedAt: $updatedAt, syncStatus: $syncStatus, deletedAt: $deletedAt)';
}


}

/// @nodoc
abstract mixin class _$WeightRecordCopyWith<$Res> implements $WeightRecordCopyWith<$Res> {
  factory _$WeightRecordCopyWith(_WeightRecord value, $Res Function(_WeightRecord) _then) = __$WeightRecordCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'pet_id') String petId, double weight,@JsonKey(name: 'record_date') DateTime? recordDate, String? notes,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt,@JsonKey(name: 'sync_status') SyncStatus syncStatus,@JsonKey(name: 'deleted_at') DateTime? deletedAt
});




}
/// @nodoc
class __$WeightRecordCopyWithImpl<$Res>
    implements _$WeightRecordCopyWith<$Res> {
  __$WeightRecordCopyWithImpl(this._self, this._then);

  final _WeightRecord _self;
  final $Res Function(_WeightRecord) _then;

/// Create a copy of WeightRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? petId = null,Object? weight = null,Object? recordDate = freezed,Object? notes = freezed,Object? createdAt = null,Object? updatedAt = null,Object? syncStatus = null,Object? deletedAt = freezed,}) {
  return _then(_WeightRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,petId: null == petId ? _self.petId : petId // ignore: cast_nullable_to_non_nullable
as String,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double,recordDate: freezed == recordDate ? _self.recordDate : recordDate // ignore: cast_nullable_to_non_nullable
as DateTime?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as SyncStatus,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
