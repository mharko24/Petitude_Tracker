import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/domain/sync_status.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/utils/date_time_x.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/async_gate.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../domain/behavior_log.dart';
import '../providers/behavior_providers.dart';

class BehaviorScreen extends ConsumerStatefulWidget {
  const BehaviorScreen({super.key});

  @override
  ConsumerState<BehaviorScreen> createState() => _BehaviorScreenState();
}

class _BehaviorScreenState extends ConsumerState<BehaviorScreen> {
  static const _activities = <String>[
    'feeding',
    'exercise',
    'grooming',
    'medication',
    'vet_visit',
    'mood',
  ];
  static const _moods = <String>[
    'Happy',
    'Calm',
    'Energetic',
    'Sleepy',
    'Anxious',
  ];

  final _formKey = GlobalKey<FormState>();
  final _note = TextEditingController();
  String _activity = _activities.first;
  String _mood = _moods.first;
  bool _saving = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pet = ref.watch(selectedPetProvider);
    if (pet == null) {
      return EmptyState(
        icon: LucideIcons.activity,
        title: 'Choose a pet first',
        message: 'Logs need a pet profile.',
        actionLabel: 'Add a pet',
        onAction: () => context.go(Routes.petNew),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        100,
      ),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Quick log for ${pet.name}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    initialValue: _activity,
                    decoration: const InputDecoration(labelText: 'Activity'),
                    items: [
                      for (final value in _activities)
                        DropdownMenuItem(
                          value: value,
                          child: Text(value.replaceAll('_', ' ')),
                        ),
                    ],
                    onChanged: (value) {
                      if (value != null) setState(() => _activity = value);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DropdownButtonFormField<String>(
                    initialValue: _mood,
                    decoration: const InputDecoration(labelText: 'Mood'),
                    items: [
                      for (final value in _moods)
                        DropdownMenuItem(value: value, child: Text(value)),
                    ],
                    onChanged: (value) {
                      if (value != null) setState(() => _mood = value);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _note,
                    decoration: const InputDecoration(
                      labelText: 'Note (optional)',
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FilledButton.icon(
                    onPressed: _saving ? null : _save,
                    icon: const Icon(LucideIcons.check, size: 18),
                    label: Text(_saving ? 'Saving...' : 'Save log'),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        const SectionTitle(title: 'Recent activity'),
        const SizedBox(height: AppSpacing.sm),
        AsyncGate<List<BehaviorLog>>(
          value: ref.watch(behaviorLogsProvider),
          empty: const EmptyState(
            icon: LucideIcons.notebookPen,
            title: 'No activity yet',
            message: 'Use the quick log above to record something.',
          ),
          builder: (logs) => Card(
            child: Column(
              children: [
                for (final log in logs)
                  ListTile(
                    leading: const Icon(LucideIcons.activity),
                    title: Text(log.activityType.replaceAll('_', ' ')),
                    subtitle: Text(_detail(log)),
                    trailing: Text(log.loggedAt.timeAgo()),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final petId = ref.read(selectedPetProvider)!.id;
    final now = DateTime.now();
    final log = BehaviorLog(
      id: IdGenerator.newId(),
      petId: petId,
      activityType: _activity,
      details: <String, dynamic>{
        'mood': _mood,
        'note': _note.text.trim(),
      },
      loggedAt: now,
      createdAt: now,
      updatedAt: now,
      syncStatus: SyncStatus.pending,
      deletedAt: null,
    );
    await ref.read(behaviorRepositoryProvider).save(log);
    _note.clear();
    if (mounted) setState(() => _saving = false);
  }

  String _detail(BehaviorLog log) {
    final mood = log.details['mood'] as String?;
    final note = log.details['note'] as String?;
    if (mood != null && note != null && note.isNotEmpty) return '$mood · $note';
    return mood ?? note ?? '';
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: Theme.of(context).textTheme.titleMedium);
  }
}
