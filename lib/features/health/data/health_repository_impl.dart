import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/sync_status.dart';
import '../../../core/state/data_changes.dart';
import '../domain/health_entities.dart';
import '../domain/health_repository.dart';

final class HealthRepositoryImpl implements HealthRepository {
  const HealthRepositoryImpl(this._db, this._ref);

  final AppDatabase _db;
  final Ref _ref;

  @override
  Stream<List<HealthRecord>> watchHealthRecords({String? petId}) {
    final query = _db.select(_db.petHealthRecords)
      ..where((row) => row.deletedAt.isNull());
    if (petId != null) {
      query.where((row) => row.petId.equals(petId));
    }
    query.orderBy([(row) => OrderingTerm.desc(row.updatedAt)]);
    return query.watch().map((rows) => rows.map(_mapHealth).toList());
  }

  @override
  Future<void> saveHealthRecord(HealthRecord record) async {
    await _db.into(_db.petHealthRecords).insert(
          PetHealthRecordsCompanion(
            id: Value(record.id),
            petId: Value(record.petId),
            recordType: Value(record.recordType),
            description: Value(record.description),
            doctorNotes: Value(record.doctorNotes),
            recordDate: Value(record.recordDate),
            attachmentUrl: Value(record.attachmentUrl),
            createdAt: Value(record.createdAt),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync(
        'pet_health_records', record.id, jsonEncode(record.toJson()));
    notifyDataChanged(_ref);
  }

  @override
  Future<void> deleteHealthRecord(String id) async {
    final now = DateTime.now();
    await (_db.update(_db.petHealthRecords)..where((row) => row.id.equals(id)))
        .write(PetHealthRecordsCompanion(
      updatedAt: Value(now),
      syncStatus: Value(SyncStatus.deleted.value),
      deletedAt: Value(now),
    ));
    await _db.enqueueSync('pet_health_records', id, '{}', status: 'delete');
    notifyDataChanged(_ref);
  }

  @override
  Stream<List<Vaccination>> watchVaccinations({String? petId}) {
    final query = _db.select(_db.vaccinations)
      ..where((row) => row.deletedAt.isNull());
    if (petId != null) {
      query.where((row) => row.petId.equals(petId));
    }
    query.orderBy([(row) => OrderingTerm.asc(row.nextDueDate)]);
    return query.watch().map((rows) => rows.map(_mapVaccination).toList());
  }

  @override
  Future<void> saveVaccination(Vaccination vaccination) async {
    await _db.into(_db.vaccinations).insert(
          VaccinationsCompanion(
            id: Value(vaccination.id),
            petId: Value(vaccination.petId),
            vaccineName: Value(vaccination.vaccineName),
            status: Value(vaccination.status),
            dateAdministered: Value(vaccination.dateAdministered),
            nextDueDate: Value(vaccination.nextDueDate),
            createdAt: Value(vaccination.createdAt),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync(
        'vaccinations', vaccination.id, jsonEncode(vaccination.toJson()));
    notifyDataChanged(_ref);
  }

  @override
  Future<void> deleteVaccination(String id) async {
    final now = DateTime.now();
    await (_db.update(_db.vaccinations)..where((row) => row.id.equals(id)))
        .write(VaccinationsCompanion(
      updatedAt: Value(now),
      syncStatus: Value(SyncStatus.deleted.value),
      deletedAt: Value(now),
    ));
    await _db.enqueueSync('vaccinations', id, '{}', status: 'delete');
    notifyDataChanged(_ref);
  }

  @override
  Stream<List<Medication>> watchMedications({String? petId}) {
    final query = _db.select(_db.medications)
      ..where((row) => row.deletedAt.isNull());
    if (petId != null) {
      query.where((row) => row.petId.equals(petId));
    }
    query.orderBy([(row) => OrderingTerm.desc(row.updatedAt)]);
    return query.watch().map((rows) => rows.map(_mapMedication).toList());
  }

  @override
  Future<void> saveMedication(Medication medication) async {
    await _db.into(_db.medications).insert(
          MedicationsCompanion(
            id: Value(medication.id),
            petId: Value(medication.petId),
            medicineName: Value(medication.medicineName),
            dosage: Value(medication.dosage),
            frequency: Value(medication.frequency),
            startDate: Value(medication.startDate),
            endDate: Value(medication.endDate),
            notes: Value(medication.notes),
            reminderEnabled: Value(medication.reminderEnabled),
            reminderTimes: Value(jsonEncode(medication.reminderTimes)),
            createdAt: Value(medication.createdAt),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync(
        'medications', medication.id, jsonEncode(medication.toJson()));
    notifyDataChanged(_ref);
  }

  @override
  Future<void> deleteMedication(String id) async {
    final now = DateTime.now();
    await (_db.update(_db.medications)..where((row) => row.id.equals(id)))
        .write(MedicationsCompanion(
      updatedAt: Value(now),
      syncStatus: Value(SyncStatus.deleted.value),
      deletedAt: Value(now),
    ));
    await _db.enqueueSync('medications', id, '{}', status: 'delete');
    notifyDataChanged(_ref);
  }

  @override
  Stream<List<WeightRecord>> watchWeightRecords({String? petId}) {
    final query = _db.select(_db.weightRecords)
      ..where((row) => row.deletedAt.isNull());
    if (petId != null) {
      query.where((row) => row.petId.equals(petId));
    }
    query.orderBy([(row) => OrderingTerm.desc(row.recordDate)]);
    return query.watch().map((rows) => rows.map(_mapWeight).toList());
  }

  @override
  Future<void> saveWeightRecord(WeightRecord record) async {
    await _db.into(_db.weightRecords).insert(
          WeightRecordsCompanion(
            id: Value(record.id),
            petId: Value(record.petId),
            weight: Value(record.weight),
            recordDate: Value(record.recordDate),
            notes: Value(record.notes),
            createdAt: Value(record.createdAt),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync(
        'weight_records', record.id, jsonEncode(record.toJson()));
    notifyDataChanged(_ref);
  }

  @override
  Future<void> deleteWeightRecord(String id) async {
    final now = DateTime.now();
    await (_db.update(_db.weightRecords)..where((row) => row.id.equals(id)))
        .write(WeightRecordsCompanion(
      updatedAt: Value(now),
      syncStatus: Value(SyncStatus.deleted.value),
      deletedAt: Value(now),
    ));
    await _db.enqueueSync('weight_records', id, '{}', status: 'delete');
    notifyDataChanged(_ref);
  }

  HealthRecord _mapHealth(HealthRecordRow row) => HealthRecord(
        id: row.id,
        petId: row.petId,
        recordType: row.recordType,
        description: row.description,
        doctorNotes: row.doctorNotes,
        recordDate: row.recordDate,
        attachmentUrl: row.attachmentUrl,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        syncStatus: SyncStatus.fromValue(row.syncStatus),
        deletedAt: row.deletedAt,
      );

  Vaccination _mapVaccination(VaccinationRow row) => Vaccination(
        id: row.id,
        petId: row.petId,
        vaccineName: row.vaccineName,
        status: row.status,
        dateAdministered: row.dateAdministered,
        nextDueDate: row.nextDueDate,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        syncStatus: SyncStatus.fromValue(row.syncStatus),
        deletedAt: row.deletedAt,
      );

  Medication _mapMedication(MedicationRow row) => Medication(
        id: row.id,
        petId: row.petId,
        medicineName: row.medicineName,
        dosage: row.dosage,
        frequency: row.frequency,
        startDate: row.startDate,
        endDate: row.endDate,
        notes: row.notes,
        reminderEnabled: row.reminderEnabled,
        reminderTimes: (jsonDecode(row.reminderTimes) as List<dynamic>)
            .map((item) => item.toString())
            .toList(),
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        syncStatus: SyncStatus.fromValue(row.syncStatus),
        deletedAt: row.deletedAt,
      );

  WeightRecord _mapWeight(WeightRecordRow row) => WeightRecord(
        id: row.id,
        petId: row.petId,
        weight: row.weight,
        recordDate: row.recordDate,
        notes: row.notes,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        syncStatus: SyncStatus.fromValue(row.syncStatus),
        deletedAt: row.deletedAt,
      );
}
