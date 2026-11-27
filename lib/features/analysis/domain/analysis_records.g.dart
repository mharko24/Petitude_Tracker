// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analysis_records.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MoodAnalysisRecord _$MoodAnalysisRecordFromJson(Map<String, dynamic> json) =>
    _MoodAnalysisRecord(
      id: json['id'] as String,
      petId: json['pet_id'] as String,
      mood: json['mood'] as String,
      moodScore: (json['mood_score'] as num?)?.toInt(),
      confidenceScore: (json['confidence_score'] as num?)?.toDouble(),
      analysisResult: json['analysis_result'] as Map<String, dynamic>,
      imageUrl: json['image_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      syncStatus: $enumDecode(_$SyncStatusEnumMap, json['sync_status']),
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
    );

Map<String, dynamic> _$MoodAnalysisRecordToJson(_MoodAnalysisRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pet_id': instance.petId,
      'mood': instance.mood,
      'mood_score': instance.moodScore,
      'confidence_score': instance.confidenceScore,
      'analysis_result': instance.analysisResult,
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

_FoodAnalysisRecord _$FoodAnalysisRecordFromJson(Map<String, dynamic> json) =>
    _FoodAnalysisRecord(
      id: json['id'] as String,
      petId: json['pet_id'] as String,
      productName: json['product_name'] as String,
      foodScore: (json['food_score'] as num?)?.toInt(),
      riskLevel: json['risk_level'] as String?,
      analysisResult: json['analysis_result'] as Map<String, dynamic>,
      imageUrl: json['image_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      syncStatus: $enumDecode(_$SyncStatusEnumMap, json['sync_status']),
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
    );

Map<String, dynamic> _$FoodAnalysisRecordToJson(_FoodAnalysisRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'pet_id': instance.petId,
      'product_name': instance.productName,
      'food_score': instance.foodScore,
      'risk_level': instance.riskLevel,
      'analysis_result': instance.analysisResult,
      'image_url': instance.imageUrl,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'sync_status': _$SyncStatusEnumMap[instance.syncStatus]!,
      'deleted_at': instance.deletedAt?.toIso8601String(),
    };
