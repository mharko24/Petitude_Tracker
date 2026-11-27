import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/router/route_names.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <(String, String, IconData, String)>[
      (
        'AI assistant',
        'Ask questions about your pet',
        LucideIcons.botMessageSquare,
        Routes.assistant,
      ),
      (
        'Health records',
        'Vaccinations, medications and checkups',
        LucideIcons.heartPulse,
        Routes.health,
      ),
      (
        'Activity history',
        'Feeding, walks and mood logs',
        LucideIcons.activity,
        Routes.behavior,
      ),
      (
        'Mood insights',
        'AI mood analysis over time',
        LucideIcons.brain,
        Routes.mood,
      ),
      (
        'Food insights',
        'Food safety and nutrition history',
        LucideIcons.utensils,
        Routes.food,
      ),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        100,
      ),
      children: [
        Text('Reports', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Explore the details behind your pet care overview.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Card(
              child: ListTile(
                leading: Icon(
                  item.$3,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: Text(item.$1),
                subtitle: Text(item.$2),
                trailing: const Icon(LucideIcons.chevronRight, size: 18),
                onTap: () => context.go(item.$4),
              ),
            ),
          ),
      ],
    );
  }
}
