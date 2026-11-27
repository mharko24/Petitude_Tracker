import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../data/call_sounds_repository_impl.dart';
import '../../domain/pet_call_sound.dart';

final callSoundsRepositoryProvider = Provider<CallSoundsRepository>((ref) {
  return CallSoundsRepositoryImpl(ref.watch(appDatabaseProvider), ref);
});

final petCallSoundsProvider = StreamProvider.family<List<PetCallSound>, String>((ref, petId) {
  return ref.watch(callSoundsRepositoryProvider).watch(petId: petId);
});
