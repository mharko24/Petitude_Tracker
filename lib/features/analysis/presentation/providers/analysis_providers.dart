import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/database/app_database.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/network/ai_client.dart';
import '../../domain/analysis_records.dart';
import '../../domain/analyzers.dart';
import '../../data/remote_analyzers.dart';

final moodAnalysesProvider = StreamProvider<List<MoodAnalysisRecord>>((ref) {
  final petId = ref.watch(selectedPetProvider)?.id;
  return ref.watch(analysisRepositoryProvider).watchMoodAnalyses(petId: petId);
});

final foodAnalysesProvider = StreamProvider<List<FoodAnalysisRecord>>((ref) {
  final petId = ref.watch(selectedPetProvider)?.id;
  return ref.watch(analysisRepositoryProvider).watchFoodAnalyses(petId: petId);
});

final aiClientProvider = Provider<AiClient>((ref) {
  final baseUrl =
      ref.watch(aiBaseUrlProvider).valueOrNull ?? AppDatabase.defaultAiBaseUrl;
  final client = AiClient(baseUrl: baseUrl);
  ref.onDispose(client.close);
  return client;
});

final moodAnalyzerProvider = Provider<MoodAnalyzer>((ref) {
  final petName = ref.watch(selectedPetProvider)?.name ?? 'Pettitude pet';
  return GeminiMoodAnalyzer(ref.watch(aiClientProvider), petName: petName);
});

final foodAnalyzerProvider = Provider<FoodLabelAnalyzer>((ref) {
  final petName = ref.watch(selectedPetProvider)?.name ?? 'Pettitude pet';
  return GeminiFoodAnalyzer(ref.watch(aiClientProvider), petName: petName);
});
