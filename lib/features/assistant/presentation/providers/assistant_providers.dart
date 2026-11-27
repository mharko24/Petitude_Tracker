import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../data/ai_chat_repository_impl.dart';
import '../../domain/ai_chat.dart';

final aiChatRepositoryProvider = Provider<AiChatRepository>((ref) {
  return AiChatRepositoryImpl(ref.watch(appDatabaseProvider), ref);
});

final aiChatHistoryProvider = StreamProvider<List<AiChatEntry>>((ref) {
  final petId = ref.watch(selectedPetProvider)?.id;
  return ref.watch(aiChatRepositoryProvider).watchHistory(petId: petId);
});
