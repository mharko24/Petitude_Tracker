import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pettitude_tracker/core/di/providers.dart';
import 'package:pettitude_tracker/core/domain/sync_status.dart';
import 'package:pettitude_tracker/core/theme/app_theme.dart';
import 'package:pettitude_tracker/features/dashboard/domain/dashboard_summary.dart';
import 'package:pettitude_tracker/features/dashboard/presentation/providers/dashboard_providers.dart';
import 'package:pettitude_tracker/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:pettitude_tracker/features/pets/domain/pet.dart';

void main() {
  testWidgets('dashboard fits a small screen without overflow', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final now = DateTime(2026, 11, 23, 9);
    final pet = Pet(
      id: 'pet-1',
      ownerId: 'local-account',
      name: 'Buddy',
      species: 'Dog',
      breed: 'Golden Retriever',
      gender: 'Male',
      birthday: DateTime(2020),
      weight: 30,
      color: 'Golden',
      notes: '',
      createdAt: now,
      updatedAt: now,
      syncStatus: SyncStatus.synced,
    );
    final summary = DashboardSummary(
      totalPets: 1,
      upcomingVaccinations: 1,
      todayActivities: 1,
      recentHealthRecords: 1,
      totalActivities: 5,
      mealsToday: 1,
      upcomingReminders: 2,
      nextVaccination: null,
      timeline: const <TimelineEntry>[],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          petsProvider.overrideWith((ref) => Stream<List<Pet>>.value([pet])),
          dashboardSummaryProvider.overrideWith((ref) => Future.value(summary)),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          home: const DashboardScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Buddy'), findsOneWidget);
    expect(find.text('Upcoming Reminders'), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });
}
