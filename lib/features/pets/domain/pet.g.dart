// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Pet _$PetFromJson(Map<String, dynamic> json) => _Pet(
  id: json['id'] as String,
  ownerId: json['owner_id'] as String,
  name: json['name'] as String,
  species: json['species'] as String,
  breed: json['breed'] as String,
  gender: json['gender'] as String,
  birthday: json['birthday'] == null
      ? null
      : DateTime.parse(json['birthday'] as String),
  weight: (json['weight'] as num).toDouble(),
  color: json['color'] as String,
  notes: json['notes'] as String,
  imageUrl: json['image_url'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
  syncStatus: $enumDecode(_$SyncStatusEnumMap, json['sync_status']),
  deletedAt: json['deleted_at'] == null
      ? null
      : DateTime.parse(json['deleted_at'] as String),
);

Map<String, dynamic> _$PetToJson(_Pet instance) => <String, dynamic>{
  'id': instance.id,
  'owner_id': instance.ownerId,
  'name': instance.name,
  'species': instance.species,
  'breed': instance.breed,
  'gender': instance.gender,
  'birthday': instance.birthday?.toIso8601String(),
  'weight': instance.weight,
  'color': instance.color,
  'notes': instance.notes,
  'image_url': instance.imageUrl,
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
