import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/sync_status.dart';
import '../../../core/state/data_changes.dart';
import '../domain/analysis_records.dart';
import '../domain/analysis_repository.dart';

final class AnalysisRepositoryImpl implements AnalysisRepository {
  const AnalysisRepositoryImpl(this._db, this._ref);

  final AppDatabase _db;
  final Ref _ref;

  @override
  Stream<List<MoodAnalysisRecord>> watchMoodAnalyses({String? petId}) {
    final query = _db.select(_db.moodAnalyses)
      ..where((row) => row.deletedAt.isNull());
    if (petId != null) {
      query.where((row) => row.petId.equals(petId));
    }
    query.orderBy([(row) => OrderingTerm.desc(row.createdAt)]);
    return query.watch().map((rows) => rows.map(_mapMood).toList());
  }

  @override
  Future<void> saveMoodAnalysis(MoodAnalysisRecord record) async {
    await _db.into(_db.moodAnalyses).insert(
          MoodAnalysesCompanion(
            id: Value(record.id),
            petId: Value(record.petId),
            mood: Value(record.mood),
            moodScore: Value(record.moodScore),
            confidenceScore: Value(record.confidenceScore),
            analysisResult: Value(jsonEncode(record.analysisResult)),
            imageUrl: Value(record.imageUrl),
            createdAt: Value(record.createdAt),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync(
        'mood_analysis', record.id, jsonEncode(record.toJson()));
    notifyDataChanged(_ref);
  }

  @override
  Stream<List<FoodAnalysisRecord>> watchFoodAnalyses({String? petId}) {
    final query = _db.select(_db.foodAnalyses)
      ..where((row) => row.deletedAt.isNull());
    if (petId != null) {
      query.where((row) => row.petId.equals(petId));
    }
    query.orderBy([(row) => OrderingTerm.desc(row.createdAt)]);
    return query.watch().map((rows) => rows.map(_mapFood).toList());
  }

  @override
  Future<void> saveFoodAnalysis(FoodAnalysisRecord record) async {
    await _db.into(_db.foodAnalyses).insert(
          FoodAnalysesCompanion(
            id: Value(record.id),
            petId: Value(record.petId),
            productName: Value(record.productName),
            foodScore: Value(record.foodScore),
            riskLevel: Value(record.riskLevel),
            analysisResult: Value(jsonEncode(record.analysisResult)),
            imageUrl: Value(record.imageUrl),
            createdAt: Value(record.createdAt),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync(
        'food_analysis', record.id, jsonEncode(record.toJson()));
    notifyDataChanged(_ref);
  }

  MoodAnalysisRecord _mapMood(MoodAnalysisRow row) => MoodAnalysisRecord(
        id: row.id,
        petId: row.petId,
        mood: row.mood,
        moodScore: row.moodScore,
        confidenceScore: row.confidenceScore,
        analysisResult: Map<String, dynamic>.from(
          jsonDecode(row.analysisResult) as Map<String, dynamic>,
        ),
        imageUrl: row.imageUrl,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        syncStatus: SyncStatus.fromValue(row.syncStatus),
        deletedAt: row.deletedAt,
      );

  FoodAnalysisRecord _mapFood(FoodAnalysisRow row) => FoodAnalysisRecord(
        id: row.id,
        petId: row.petId,
        productName: row.productName,
        foodScore: row.foodScore,
        riskLevel: row.riskLevel,
        analysisResult: Map<String, dynamic>.from(
          jsonDecode(row.analysisResult) as Map<String, dynamic>,
        ),
        imageUrl: row.imageUrl,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        syncStatus: SyncStatus.fromValue(row.syncStatus),
        deletedAt: row.deletedAt,
      );
}
