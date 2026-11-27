import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../../../core/state/data_changes.dart';
import '../../domain/dashboard_summary.dart';

final dashboardSummaryProvider = FutureProvider<DashboardSummary>((ref) async {
  ref.watch(dataRevisionProvider);
  ref.watch(activeAccountIdProvider);

  final pets = await ref.watch(petsProvider.future);
  final petIds = pets.map((pet) => pet.id).toSet();
  if (petIds.isEmpty) return DashboardSummary.empty();

  final health = ref.watch(healthRepositoryProvider);
  final behavior = ref.watch(behaviorRepositoryProvider);

  final vaccinations = (await health.watchVaccinations().first)
      .where((item) => petIds.contains(item.petId))
      .toList();
  final medications = (await health.watchMedications().first)
      .where((item) => petIds.contains(item.petId))
      .toList();
  final records = (await health.watchHealthRecords().first)
      .where((item) => petIds.contains(item.petId))
      .toList();
  final logs = (await behavior.watchLogs().first)
      .where((item) => petIds.contains(item.petId))
      .toList();

  return DashboardSummary.build(
    pets: pets,
    vaccinations: vaccinations,
    medications: medications,
    healthRecords: records,
    behaviorLogs: logs,
    now: DateTime.now(),
  );
});
