import 'package:flutter_test/flutter_test.dart';

import 'package:pettitude_tracker/core/domain/sync_status.dart';
import 'package:pettitude_tracker/features/behavior/domain/behavior_log.dart';
import 'package:pettitude_tracker/features/dashboard/domain/dashboard_summary.dart';
import 'package:pettitude_tracker/features/health/domain/health_entities.dart';
import 'package:pettitude_tracker/features/pets/domain/pet.dart';

void main() {
  test('builds dashboard counts and sorted timeline', () {
    final now = DateTime(2026, 11, 23, 12);
    final pet = Pet(
      id: 'pet-1',
      ownerId: 'local-account',
      name: 'Milo',
      species: 'Dog',
      breed: 'Terrier',
      gender: 'Male',
      birthday: DateTime(2020),
      weight: 12,
      color: 'Brown',
      notes: '',
      createdAt: now,
      updatedAt: now,
      syncStatus: SyncStatus.synced,
    );
    final vaccination = Vaccination(
      id: 'vax-1',
      petId: pet.id,
      vaccineName: 'Rabies',
      status: 'completed',
      dateAdministered: now.subtract(const Duration(days: 10)),
      nextDueDate: now.add(const Duration(days: 10)),
      createdAt: now,
      updatedAt: now,
      syncStatus: SyncStatus.synced,
    );
    final medication = Medication(
      id: 'med-1',
      petId: pet.id,
      medicineName: 'Heartguard',
      dosage: '1 tablet',
      frequency: 'monthly',
      startDate: now.subtract(const Duration(days: 2)),
      endDate: null,
      notes: null,
      reminderEnabled: false,
      reminderTimes: const [],
      createdAt: now,
      updatedAt: now,
      syncStatus: SyncStatus.synced,
    );
    final record = HealthRecord(
      id: 'record-1',
      petId: pet.id,
      recordType: 'Checkup',
      description: 'Annual exam',
      doctorNotes: null,
      recordDate: now.subtract(const Duration(days: 1)),
      attachmentUrl: null,
      createdAt: now,
      updatedAt: now,
      syncStatus: SyncStatus.synced,
    );
    final log = BehaviorLog(
      id: 'log-1',
      petId: pet.id,
      activityType: 'feeding',
      details: const {'mood': 'Happy', 'note': 'Breakfast'},
      loggedAt: now,
      createdAt: now,
      updatedAt: now,
      syncStatus: SyncStatus.synced,
    );

    final summary = DashboardSummary.build(
      pets: [pet],
      vaccinations: [vaccination],
      medications: [medication],
      healthRecords: [record],
      behaviorLogs: [log],
      now: now,
    );

    expect(summary.totalPets, 1);
    expect(summary.upcomingVaccinations, 1);
    expect(summary.todayActivities, 1);
    expect(summary.recentHealthRecords, 1);
    expect(summary.totalActivities, 1);
    expect(summary.mealsToday, 1);
    expect(summary.upcomingReminders, 1);
    expect(summary.nextVaccination?.id, 'vax-1');
    expect(summary.timeline, hasLength(4));
    expect(summary.timeline.first.title, 'Feeding');
  });
}
