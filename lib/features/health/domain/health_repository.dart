import '../domain/health_entities.dart';

abstract interface class HealthRepository {
  Stream<List<HealthRecord>> watchHealthRecords({String? petId});
  Future<void> saveHealthRecord(HealthRecord record);
  Future<void> deleteHealthRecord(String id);

  Stream<List<Vaccination>> watchVaccinations({String? petId});
  Future<void> saveVaccination(Vaccination vaccination);
  Future<void> deleteVaccination(String id);

  Stream<List<Medication>> watchMedications({String? petId});
  Future<void> saveMedication(Medication medication);
  Future<void> deleteMedication(String id);

  Stream<List<WeightRecord>> watchWeightRecords({String? petId});
  Future<void> saveWeightRecord(WeightRecord record);
  Future<void> deleteWeightRecord(String id);
}
