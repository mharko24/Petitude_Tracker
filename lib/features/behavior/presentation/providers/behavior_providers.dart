import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../domain/behavior_log.dart';

final behaviorLogsProvider = StreamProvider<List<BehaviorLog>>((ref) {
  final selected = ref.watch(selectedPetProvider);
  return ref
      .watch(behaviorRepositoryProvider)
      .watchLogs(petId: selected?.id);
});
