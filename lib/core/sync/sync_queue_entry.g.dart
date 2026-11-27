// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_queue_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncQueueEntry _$SyncQueueEntryFromJson(Map<String, dynamic> json) =>
    _SyncQueueEntry(
      id: json['id'] as String,
      tableName: json['table_name'] as String,
      remoteId: json['remote_id'] as String?,
      payload: json['payload'] as Map<String, dynamic>,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$SyncQueueEntryToJson(_SyncQueueEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'table_name': instance.tableName,
      'remote_id': instance.remoteId,
      'payload': instance.payload,
      'status': instance.status,
      'created_at': instance.createdAt.toIso8601String(),
    };
