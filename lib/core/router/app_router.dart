import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/analysis/presentation/screens/food_analysis_screen.dart';
import '../../features/analysis/presentation/screens/mood_analysis_screen.dart';
import '../../features/assistant/presentation/screens/assistant_screen.dart';
import '../../features/behavior/presentation/screens/behavior_screen.dart';
import '../../features/clinics/presentation/screens/clinic_finder_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/dashboard/presentation/screens/reports_screen.dart';
import '../../features/health/presentation/screens/health_screen.dart';
import '../../features/pets/presentation/screens/pet_detail_screen.dart';
import '../../features/pets/presentation/screens/pet_form_screen.dart';
import '../../features/pets/presentation/screens/pets_list_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/sounds/presentation/screens/pet_call_sounds_screen.dart';
import 'app_shell.dart';
import 'route_names.dart';
import 'splash_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: Routes.splash,
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: Routes.dashboard,
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: Routes.pets,
            builder: (context, state) => const PetsListScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const PetFormScreen(),
              ),
              GoRoute(
                path: ':id/edit',
                builder: (context, state) =>
                    PetFormScreen(petId: state.pathParameters['id']),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    PetDetailScreen(petId: state.pathParameters['id']!),
                routes: [
                  GoRoute(
                    path: 'sounds',
                    builder: (context, state) =>
                        PetCallSoundsScreen(petId: state.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: Routes.health,
            builder: (context, state) => const HealthScreen(),
          ),
          GoRoute(
            path: Routes.reports,
            builder: (context, state) => const ReportsScreen(),
          ),
          GoRoute(
            path: Routes.assistant,
            builder: (context, state) => const AssistantScreen(),
          ),
          GoRoute(
            path: Routes.behavior,
            builder: (context, state) => const BehaviorScreen(),
          ),
          GoRoute(
            path: Routes.mood,
            builder: (context, state) => const MoodAnalysisScreen(),
          ),
          GoRoute(
            path: Routes.food,
            builder: (context, state) => const FoodAnalysisScreen(),
          ),
          GoRoute(
            path: Routes.clinics,
            builder: (context, state) => const ClinicFinderScreen(),
          ),
          GoRoute(
            path: Routes.settings,
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page not found')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('No page for ${state.uri}'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => context.go(Routes.dashboard),
                child: const Text('Back to dashboard'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
});
