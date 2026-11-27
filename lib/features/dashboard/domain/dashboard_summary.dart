import '../../behavior/domain/behavior_log.dart';
import '../../health/domain/health_entities.dart';
import '../../pets/domain/pet.dart';

enum TimelineKind { feeding, medication, vetVisit, vaccination, behavior }

class TimelineEntry {
  const TimelineEntry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.kind,
    required this.date,
  });

  final String id;
  final String title;
  final String subtitle;
  final TimelineKind kind;
  final DateTime date;
}

class DashboardSummary {
  const DashboardSummary({
    required this.totalPets,
    required this.upcomingVaccinations,
    required this.todayActivities,
    required this.recentHealthRecords,
    required this.totalActivities,
    required this.mealsToday,
    required this.upcomingReminders,
    required this.nextVaccination,
    required this.timeline,
  });

  final int totalPets;
  final int upcomingVaccinations;
  final int todayActivities;
  final int recentHealthRecords;
  final int totalActivities;
  final int mealsToday;
  final int upcomingReminders;
  final Vaccination? nextVaccination;
  final List<TimelineEntry> timeline;

  factory DashboardSummary.empty() => const DashboardSummary(
        totalPets: 0,
        upcomingVaccinations: 0,
        todayActivities: 0,
        recentHealthRecords: 0,
        totalActivities: 0,
        mealsToday: 0,
        upcomingReminders: 0,
        nextVaccination: null,
        timeline: <TimelineEntry>[],
      );

  factory DashboardSummary.build({
    required List<Pet> pets,
    required List<Vaccination> vaccinations,
    required List<Medication> medications,
    required List<HealthRecord> healthRecords,
    required List<BehaviorLog> behaviorLogs,
    required DateTime now,
  }) {
    final today = DateTime(now.year, now.month, now.day);
    final inThirtyDays = today.add(const Duration(days: 30));

    final upcomingVaccinations = vaccinations.where((vaccination) {
      final due = vaccination.nextDueDate;
      return due != null && !due.isBefore(today) && !due.isAfter(inThirtyDays);
    }).toList()
      ..sort((a, b) => a.nextDueDate!.compareTo(b.nextDueDate!));

    final todayLogs = behaviorLogs.where((log) {
      final logged = log.loggedAt;
      return logged.year == today.year &&
          logged.month == today.month &&
          logged.day == today.day;
    }).length;

    final mealsToday = behaviorLogs
        .where((log) => log.activityType == 'feeding')
        .where((log) {
      final logged = log.loggedAt;
      return logged.year == today.year &&
          logged.month == today.month &&
          logged.day == today.day;
    }).length;

    final activeReminders = medications.where((medication) {
      final end = medication.endDate;
      return medication.reminderEnabled && (end == null || !end.isBefore(today));
    }).length;

    final timeline = <TimelineEntry>[
      for (final log in behaviorLogs)
        TimelineEntry(
          id: log.id,
          title: _titleForActivity(log.activityType),
          subtitle: _behaviorDetail(log),
          kind: _kindForActivity(log.activityType),
          date: log.loggedAt,
        ),
      for (final vaccination in vaccinations.where((v) => v.dateAdministered != null))
        TimelineEntry(
          id: vaccination.id,
          title: '${vaccination.vaccineName} vaccination',
          subtitle: vaccination.status,
          kind: TimelineKind.vaccination,
          date: vaccination.dateAdministered!,
        ),
      for (final record in healthRecords)
        TimelineEntry(
          id: record.id,
          title: record.description.isEmpty ? record.recordType : record.description,
          subtitle: record.recordType,
          kind: TimelineKind.vetVisit,
          date: record.recordDate ?? record.createdAt,
        ),
      for (final medication in medications.where((m) => m.startDate != null))
        TimelineEntry(
          id: medication.id,
          title: medication.medicineName,
          subtitle: '${medication.dosage} · ${medication.frequency}',
          kind: TimelineKind.medication,
          date: medication.startDate!,
        ),
    ]..sort((a, b) => b.date.compareTo(a.date));

    return DashboardSummary(
      totalPets: pets.length,
      upcomingVaccinations: upcomingVaccinations.length,
      todayActivities: todayLogs,
      recentHealthRecords: healthRecords.length,
      totalActivities: behaviorLogs.length,
      mealsToday: mealsToday,
      upcomingReminders: upcomingVaccinations.length + activeReminders,
      nextVaccination: upcomingVaccinations.isEmpty
          ? null
          : upcomingVaccinations.first,
      timeline: timeline.take(12).toList(growable: false),
    );
  }

  static TimelineKind _kindForActivity(String type) => switch (type) {
        'feeding' => TimelineKind.feeding,
        'medication' => TimelineKind.medication,
        'vet_visit' => TimelineKind.vetVisit,
        'vaccination' => TimelineKind.vaccination,
        _ => TimelineKind.behavior,
      };

  static String _titleForActivity(String type) => switch (type) {
        'feeding' => 'Feeding',
        'exercise' => 'Exercise',
        'grooming' => 'Grooming',
        'medication' => 'Medication',
        'vet_visit' => 'Vet visit',
        _ => 'Mood logged',
      };

  static String _behaviorDetail(BehaviorLog log) {
    final mood = log.details['mood'] as String?;
    final note = log.details['note'] as String?;
    if (mood != null && note != null && note.isNotEmpty) return '$mood · $note';
    if (mood != null) return mood;
    if (note != null && note.isNotEmpty) return note;
    return log.activityType.replaceAll('_', ' ');
  }
}
