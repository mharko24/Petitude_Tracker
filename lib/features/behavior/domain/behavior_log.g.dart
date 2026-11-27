// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'behavior_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BehaviorLog _$BehaviorLogFromJson(Map<String, dynamic> json) => _BehaviorLog(
  id: json['id'] as String,
  petId: json['pet_id'] as String,
  activityType: json['activity_type'] as String,
  details: json['details'] as Map<String, dynamic>,
  loggedAt: DateTime.parse(json['logged_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  syncStatus: $enumDecode(_$SyncStatusEnumMap, json['sync_status']),
  deletedAt: json['deleted_at'] == null
      ? null
      : DateTime.parse(json['deleted_at'] as String),
);

Map<String, dynamic> _$BehaviorLogToJson(_BehaviorLog instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pet_id': instance.petId,
      'activity_type': instance.activityType,
      'details': instance.details,
      'logged_at': instance.loggedAt.toIso8601String(),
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
