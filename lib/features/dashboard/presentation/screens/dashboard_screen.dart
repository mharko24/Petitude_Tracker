import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/utils/date_time_x.dart';
import '../../../../core/widgets/async_gate.dart';
import '../../../pets/domain/pet.dart';
import '../../domain/dashboard_summary.dart';
import '../providers/dashboard_providers.dart';
import '../widgets/dashboard_components.dart';
import '../widgets/pet_wellness_card.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petsAsync = ref.watch(petsProvider);
    final summaryAsync = ref.watch(dashboardSummaryProvider);

    return SafeArea(
      top: true,
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          120,
        ),
        children: [
          DashboardHeader(
            onNotificationsTap: () =>
                _showNotifications(context, summaryAsync.valueOrNull),
            onAssistantTap: () => context.go(Routes.assistant),
            onSettingsTap: () => context.go(Routes.settings),
          ),
          const SizedBox(height: AppSpacing.xl),
          const WelcomeSection(),
          const SizedBox(height: AppSpacing.xl),
          AsyncGate<List<Pet>>(
            value: petsAsync,
            empty: _NoPetsCard(onAdd: () => context.go(Routes.petNew)),
            builder: (pets) => PetWellnessCard(pets: pets),
          ),
          const SizedBox(height: AppSpacing.xl),
          AsyncGate<DashboardSummary>(
            value: summaryAsync,
            builder: (summary) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _StatsGrid(summary: summary),
                const SizedBox(height: AppSpacing.xl),
                DashboardSectionHeader(
                  icon: LucideIcons.clock3,
                  title: 'Recent Activity',
                  actionLabel: 'See All',
                  onActionTap: () => context.go(Routes.behavior),
                ),
                const SizedBox(height: AppSpacing.md),
                _RecentActivityCard(summary: summary),
                const SizedBox(height: AppSpacing.xl),
                DashboardSectionHeader(
                  icon: LucideIcons.bell,
                  title: 'Upcoming Reminders',
                  actionLabel: 'See All',
                  onActionTap: () => context.go(Routes.health),
                ),
                const SizedBox(height: AppSpacing.md),
                _ReminderCard(summary: summary),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showNotifications(BuildContext context, DashboardSummary? summary) {
    final vaccination = summary?.nextVaccination;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.darkCardAlt,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Notifications',
                style: Theme.of(
                  sheetContext,
                ).textTheme.titleMedium?.copyWith(color: AppColors.darkText),
              ),
              const SizedBox(height: AppSpacing.md),
              if (vaccination == null)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: Text(
                    "You're all caught up.",
                    style: TextStyle(color: AppColors.darkTextSecondary),
                  ),
                )
              else
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.warning.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      LucideIcons.syringe,
                      size: 19,
                      color: AppColors.warning,
                    ),
                  ),
                  title: Text(
                    '${vaccination.vaccineName} booster',
                    style: const TextStyle(color: AppColors.darkText),
                  ),
                  subtitle: Text(
                    daysUntilLabel(vaccination.nextDueDate!),
                    style: const TextStyle(color: AppColors.darkTextMuted),
                  ),
                  trailing: const Icon(
                    LucideIcons.chevronRight,
                    size: 18,
                    color: AppColors.darkTextMuted,
                  ),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    context.go(Routes.health);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final stats = <(String, IconData, Color, String)>[
      (
        '${summary.upcomingReminders}',
        LucideIcons.calendarDays,
        AppColors.mintSoft,
        'Upcoming\nReminders',
      ),
      (
        '${summary.totalActivities}',
        LucideIcons.pawPrint,
        AppColors.mint,
        'Total\nActivities',
      ),
      (
        '${summary.mealsToday}',
        LucideIcons.utensils,
        AppColors.warning,
        'Meal\nToday',
      ),
      (
        '${summary.upcomingVaccinations}',
        LucideIcons.syringe,
        AppColors.notification,
        'Vaccination\nDue',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - AppSpacing.md) / 2;
        return Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.md,
          children: [
            for (final stat in stats)
              SizedBox(
                width: width,
                height: 144,
                child: DashboardStatCard(
                  value: stat.$1,
                  icon: stat.$2,
                  accent: stat.$3,
                  label: stat.$4.replaceAll('\n', ' '),
                  onTap: () => _openStat(context, stat.$2),
                ),
              ),
          ],
        );
      },
    );
  }

  void _openStat(BuildContext context, IconData icon) {
    if (icon == LucideIcons.pawPrint) {
      context.go(Routes.behavior);
    } else if (icon == LucideIcons.utensils) {
      context.go(Routes.food);
    } else {
      context.go(Routes.health);
    }
  }
}

class _RecentActivityCard extends StatelessWidget {
  const _RecentActivityCard({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final entries = summary.timeline.take(2).toList();
    if (entries.isEmpty) {
      return GlassCard(
        child: Row(
          children: [
            Icon(LucideIcons.notebookPen, color: AppColors.mint, size: 22),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                'No activity logged yet.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.darkTextSecondary,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return GlassCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      child: Column(
        children: [
          for (var i = 0; i < entries.length; i++) ...[
            if (i > 0)
              const Divider(
                height: 1,
                color: AppColors.darkBorder,
                thickness: 1,
              ),
            ActivityTile(
              icon: _iconFor(entries[i].kind),
              accent: _colorFor(entries[i].kind),
              title: entries[i].title,
              date: dashboardDateLabel(entries[i].date),
            ),
          ],
        ],
      ),
    );
  }
}

class _ReminderCard extends StatelessWidget {
  const _ReminderCard({required this.summary});

  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final vaccination = summary.nextVaccination;
    if (vaccination == null) {
      return GlassCard(
        color: AppColors.darkCardAlt,
        child: Row(
          children: [
            Icon(
              LucideIcons.circleCheck,
              color: AppColors.vividSuccess,
              size: 22,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                "You're all caught up.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.darkTextSecondary,
                ),
              ),
            ),
          ],
        ),
      );
    }

    final due = vaccination.nextDueDate!;
    final time = due.hour == 0 && due.minute == 0
        ? '9:00 AM'
        : due.formatTime();
    return ReminderCard(
      title: '${vaccination.vaccineName} Booster',
      date: '${due.formatDate('MMM d, y')} · $time',
      badge: daysUntilLabel(due),
      onTap: () => context.go(Routes.health),
    );
  }
}

class _NoPetsCard extends StatelessWidget {
  const _NoPetsCard({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          Icon(LucideIcons.pawPrint, size: 32, color: AppColors.mint),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Add your first pet',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: AppColors.darkText),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Your care overview starts here.',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.darkTextMuted),
          ),
          const SizedBox(height: AppSpacing.md),
          FilledButton.icon(
            onPressed: onAdd,
            icon: const Icon(LucideIcons.plus, size: 18),
            label: const Text('Add a pet'),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.mint,
              foregroundColor: AppColors.darkCanvas,
            ),
          ),
        ],
      ),
    );
  }
}

IconData _iconFor(TimelineKind kind) => switch (kind) {
  TimelineKind.feeding => LucideIcons.utensils,
  TimelineKind.medication => LucideIcons.pill,
  TimelineKind.vetVisit => LucideIcons.stethoscope,
  TimelineKind.vaccination => LucideIcons.syringe,
  TimelineKind.behavior => LucideIcons.pawPrint,
};

Color _colorFor(TimelineKind kind) => switch (kind) {
  TimelineKind.feeding => AppColors.warning,
  TimelineKind.medication => AppColors.notification,
  TimelineKind.vetVisit => AppColors.mintSoft,
  TimelineKind.vaccination => AppColors.mint,
  TimelineKind.behavior => AppColors.vividSuccess,
};
