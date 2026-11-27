import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../domain/health_entities.dart';

final healthVaccinationsProvider = StreamProvider<List<Vaccination>>((ref) {
  final petId = ref.watch(selectedPetProvider)?.id;
  return ref.watch(healthRepositoryProvider).watchVaccinations(petId: petId);
});

final healthMedicationsProvider = StreamProvider<List<Medication>>((ref) {
  final petId = ref.watch(selectedPetProvider)?.id;
  return ref.watch(healthRepositoryProvider).watchMedications(petId: petId);
});

final healthRecordsProvider = StreamProvider<List<HealthRecord>>((ref) {
  final petId = ref.watch(selectedPetProvider)?.id;
  return ref.watch(healthRepositoryProvider).watchHealthRecords(petId: petId);
});

final weightRecordsProvider = StreamProvider<List<WeightRecord>>((ref) {
  final petId = ref.watch(selectedPetProvider)?.id;
  return ref.watch(healthRepositoryProvider).watchWeightRecords(petId: petId);
});
