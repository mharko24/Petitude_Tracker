import '../domain/analysis_records.dart';

abstract interface class AnalysisRepository {
  Stream<List<MoodAnalysisRecord>> watchMoodAnalyses({String? petId});
  Future<void> saveMoodAnalysis(MoodAnalysisRecord record);

  Stream<List<FoodAnalysisRecord>> watchFoodAnalyses({String? petId});
  Future<void> saveFoodAnalysis(FoodAnalysisRecord record);
}
