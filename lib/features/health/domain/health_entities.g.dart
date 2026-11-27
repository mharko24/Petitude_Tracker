// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_entities.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HealthRecord _$HealthRecordFromJson(Map<String, dynamic> json) =>
    _HealthRecord(
      id: json['id'] as String,
      petId: json['pet_id'] as String,
      recordType: json['record_type'] as String,
      description: json['description'] as String,
      doctorNotes: json['doctor_notes'] as String?,
      recordDate: json['record_date'] == null
          ? null
          : DateTime.parse(json['record_date'] as String),
      attachmentUrl: json['attachment_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      syncStatus: $enumDecode(_$SyncStatusEnumMap, json['sync_status']),
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
    );

Map<String, dynamic> _$HealthRecordToJson(_HealthRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pet_id': instance.petId,
      'record_type': instance.recordType,
      'description': instance.description,
      'doctor_notes': instance.doctorNotes,
      'record_date': instance.recordDate?.toIso8601String(),
      'attachment_url': instance.attachmentUrl,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'sync_status': _$SyncStatusEnumMap[instance.syncStatus]!,
      'deleted_at': instance.deletedAt?.toIso8601String(),
    };

const _$SyncStatusEnumMap = {
  SyncStatus.pending: 'pending',
  SyncStatus.synced: 'synced',
  SyncStatus.failed: 'failed',
  SyncStatus.deleted: 'deleted',
};

_Vaccination _$VaccinationFromJson(Map<String, dynamic> json) => _Vaccination(
  id: json['id'] as String,
  petId: json['pet_id'] as String,
  vaccineName: json['vaccine_name'] as String,
  status: json['status'] as String,
  dateAdministered: json['date_administered'] == null
      ? null
      : DateTime.parse(json['date_administered'] as String),
  nextDueDate: json['next_due_date'] == null
      ? null
      : DateTime.parse(json['next_due_date'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  syncStatus: $enumDecode(_$SyncStatusEnumMap, json['sync_status']),
  deletedAt: json['deleted_at'] == null
      ? null
      : DateTime.parse(json['deleted_at'] as String),
);

Map<String, dynamic> _$VaccinationToJson(_Vaccination instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pet_id': instance.petId,
      'vaccine_name': instance.vaccineName,
      'status': instance.status,
      'date_administered': instance.dateAdministered?.toIso8601String(),
      'next_due_date': instance.nextDueDate?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'sync_status': _$SyncStatusEnumMap[instance.syncStatus]!,
      'deleted_at': instance.deletedAt?.toIso8601String(),
    };

_Medication _$MedicationFromJson(Map<String, dynamic> json) => _Medication(
  id: json['id'] as String,
  petId: json['pet_id'] as String,
  medicineName: json['medicine_name'] as String,
  dosage: json['dosage'] as String,
  frequency: json['frequency'] as String,
  startDate: json['start_date'] == null
      ? null
      : DateTime.parse(json['start_date'] as String),
  endDate: json['end_date'] == null
      ? null
      : DateTime.parse(json['end_date'] as String),
  notes: json['notes'] as String?,
  reminderEnabled: json['reminder_enabled'] as bool,
  reminderTimes: (json['reminder_times'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  syncStatus: $enumDecode(_$SyncStatusEnumMap, json['sync_status']),
  deletedAt: json['deleted_at'] == null
      ? null
      : DateTime.parse(json['deleted_at'] as String),
);

Map<String, dynamic> _$MedicationToJson(_Medication instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pet_id': instance.petId,
      'medicine_name': instance.medicineName,
      'dosage': instance.dosage,
      'frequency': instance.frequency,
      'start_date': instance.startDate?.toIso8601String(),
      'end_date': instance.endDate?.toIso8601String(),
      'notes': instance.notes,
      'reminder_enabled': instance.reminderEnabled,
      'reminder_times': instance.reminderTimes,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'sync_status': _$SyncStatusEnumMap[instance.syncStatus]!,
      'deleted_at': instance.deletedAt?.toIso8601String(),
    };

_WeightRecord _$WeightRecordFromJson(Map<String, dynamic> json) =>
    _WeightRecord(
      id: json['id'] as String,
      petId: json['pet_id'] as String,
      weight: (json['weight'] as num).toDouble(),
      recordDate: json['record_date'] == null
          ? null
          : DateTime.parse(json['record_date'] as String),
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      syncStatus: $enumDecode(_$SyncStatusEnumMap, json['sync_status']),
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
    );

Map<String, dynamic> _$WeightRecordToJson(_WeightRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pet_id': instance.petId,
      'weight': instance.weight,
      'record_date': instance.recordDate?.toIso8601String(),
      'notes': instance.notes,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'sync_status': _$SyncStatusEnumMap[instance.syncStatus]!,
      'deleted_at': instance.deletedAt?.toIso8601String(),
    };
