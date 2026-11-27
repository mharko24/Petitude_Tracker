import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/sync_status.dart';

part 'health_entities.freezed.dart';
part 'health_entities.g.dart';

@freezed
abstract class HealthRecord with _$HealthRecord {
  const factory HealthRecord({
    required String id,
    @JsonKey(name: 'pet_id') required String petId,
    @JsonKey(name: 'record_type') required String recordType,
    required String description,
    @JsonKey(name: 'doctor_notes') String? doctorNotes,
    @JsonKey(name: 'record_date') DateTime? recordDate,
    @JsonKey(name: 'attachment_url') String? attachmentUrl,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'sync_status') required SyncStatus syncStatus,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
  }) = _HealthRecord;

  factory HealthRecord.fromJson(Map<String, dynamic> json) =>
      _$HealthRecordFromJson(json);
}

@freezed
abstract class Vaccination with _$Vaccination {
  const factory Vaccination({
    required String id,
    @JsonKey(name: 'pet_id') required String petId,
    @JsonKey(name: 'vaccine_name') required String vaccineName,
    required String status,
    @JsonKey(name: 'date_administered') DateTime? dateAdministered,
    @JsonKey(name: 'next_due_date') DateTime? nextDueDate,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'sync_status') required SyncStatus syncStatus,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
  }) = _Vaccination;

  factory Vaccination.fromJson(Map<String, dynamic> json) =>
      _$VaccinationFromJson(json);
}

@freezed
abstract class Medication with _$Medication {
  const factory Medication({
    required String id,
    @JsonKey(name: 'pet_id') required String petId,
    @JsonKey(name: 'medicine_name') required String medicineName,
    required String dosage,
    required String frequency,
    @JsonKey(name: 'start_date') DateTime? startDate,
    @JsonKey(name: 'end_date') DateTime? endDate,
    String? notes,
    @JsonKey(name: 'reminder_enabled') required bool reminderEnabled,
    @JsonKey(name: 'reminder_times') required List<String> reminderTimes,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'sync_status') required SyncStatus syncStatus,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
  }) = _Medication;

  factory Medication.fromJson(Map<String, dynamic> json) =>
      _$MedicationFromJson(json);
}

@freezed
abstract class WeightRecord with _$WeightRecord {
  const factory WeightRecord({
    required String id,
    @JsonKey(name: 'pet_id') required String petId,
    required double weight,
    @JsonKey(name: 'record_date') DateTime? recordDate,
    String? notes,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'sync_status') required SyncStatus syncStatus,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
  }) = _WeightRecord;

  factory WeightRecord.fromJson(Map<String, dynamic> json) =>
      _$WeightRecordFromJson(json);
}
