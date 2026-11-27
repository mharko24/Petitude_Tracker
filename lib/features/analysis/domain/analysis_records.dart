import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/sync_status.dart';

part 'analysis_records.freezed.dart';
part 'analysis_records.g.dart';

@freezed
abstract class MoodAnalysisRecord with _$MoodAnalysisRecord {
  const factory MoodAnalysisRecord({
    required String id,
    @JsonKey(name: 'pet_id') required String petId,
    required String mood,
    @JsonKey(name: 'mood_score') int? moodScore,
    @JsonKey(name: 'confidence_score') double? confidenceScore,
    @JsonKey(name: 'analysis_result') required Map<String, dynamic> analysisResult,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'sync_status') required SyncStatus syncStatus,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
  }) = _MoodAnalysisRecord;

  factory MoodAnalysisRecord.fromJson(Map<String, dynamic> json) =>
      _$MoodAnalysisRecordFromJson(json);
}

@freezed
abstract class FoodAnalysisRecord with _$FoodAnalysisRecord {
  const factory FoodAnalysisRecord({
    required String id,
    @JsonKey(name: 'pet_id') required String petId,
    @JsonKey(name: 'product_name') required String productName,
    @JsonKey(name: 'food_score') int? foodScore,
    @JsonKey(name: 'risk_level') String? riskLevel,
    @JsonKey(name: 'analysis_result') required Map<String, dynamic> analysisResult,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'sync_status') required SyncStatus syncStatus,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
  }) = _FoodAnalysisRecord;

  factory FoodAnalysisRecord.fromJson(Map<String, dynamic> json) =>
      _$FoodAnalysisRecordFromJson(json);
}
