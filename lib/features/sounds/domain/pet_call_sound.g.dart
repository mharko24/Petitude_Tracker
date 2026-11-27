// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet_call_sound.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PetCallSound _$PetCallSoundFromJson(Map<String, dynamic> json) =>
    _PetCallSound(
      id: json['id'] as String,
      petId: json['pet_id'] as String,
      name: json['name'] as String,
      localPath: json['local_path'] as String,
      mimeType: json['mime_type'] as String,
      durationMs: (json['duration_ms'] as num?)?.toInt(),
      isFavorite: json['is_favorite'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      syncStatus: $enumDecode(_$SyncStatusEnumMap, json['sync_status']),
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
    );

Map<String, dynamic> _$PetCallSoundToJson(_PetCallSound instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pet_id': instance.petId,
      'name': instance.name,
      'local_path': instance.localPath,
      'mime_type': instance.mimeType,
      'duration_ms': instance.durationMs,
      'is_favorite': instance.isFavorite,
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
