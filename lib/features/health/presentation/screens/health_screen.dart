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
import '../../domain/health_entities.dart';
import '../providers/health_providers.dart';

class HealthScreen extends ConsumerWidget {
  const HealthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pet = ref.watch(selectedPetProvider);
    if (pet == null) {
      return EmptyState(
        icon: LucideIcons.pawPrint,
        title: 'Choose a pet first',
        message: 'Health entries belong to a pet profile.',
        actionLabel: 'Add a pet',
        onAction: () => context.go(Routes.petNew),
      );
    }

    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Chip(
                avatar: const Icon(LucideIcons.pawPrint, size: 16),
                label: Text('Tracking ${pet.name}'),
              ),
            ),
          ),
          const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Vaccines'),
              Tab(text: 'Medications'),
              Tab(text: 'Records'),
              Tab(text: 'Weight'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _VaccinationsTab(petId: pet.id),
                _MedicationsTab(petId: pet.id),
                _RecordsTab(petId: pet.id),
                _WeightTab(petId: pet.id),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VaccinationsTab extends ConsumerWidget {
  const _VaccinationsTab({required this.petId});

  final String petId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncGate<List<Vaccination>>(
      value: ref.watch(healthVaccinationsProvider),
      empty: EmptyState(
        icon: LucideIcons.syringe,
        title: 'No vaccinations',
        message: 'Add a vaccine to track due dates.',
        actionLabel: 'Add vaccination',
        onAction: () => _showAddSheet(context, petId, 0),
      ),
      builder: (items) => ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          100,
        ),
        itemCount: items.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          if (index == items.length) {
            return OutlinedButton.icon(
              onPressed: () => _showAddSheet(context, petId, 0),
              icon: const Icon(LucideIcons.plus, size: 18),
              label: const Text('Add vaccination'),
            );
          }
          final item = items[index];
          return Card(
            child: ListTile(
              leading: const Icon(LucideIcons.syringe),
              title: Text(item.vaccineName),
              subtitle: Text(
                item.nextDueDate == null
                    ? item.status
                    : '${item.status} · due ${item.nextDueDate!.formatDate()}',
              ),
              trailing: IconButton(
                icon: const Icon(LucideIcons.trash2),
                onPressed: () =>
                    ref.read(healthRepositoryProvider).deleteVaccination(item.id),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _MedicationsTab extends ConsumerWidget {
  const _MedicationsTab({required this.petId});

  final String petId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncGate<List<Medication>>(
      value: ref.watch(healthMedicationsProvider),
      empty: EmptyState(
        icon: LucideIcons.pill,
        title: 'No medications',
        message: 'Add dosage and frequency details.',
        actionLabel: 'Add medication',
        onAction: () => _showAddSheet(context, petId, 1),
      ),
      builder: (items) => ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          100,
        ),
        itemCount: items.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          if (index == items.length) {
            return OutlinedButton.icon(
              onPressed: () => _showAddSheet(context, petId, 1),
              icon: const Icon(LucideIcons.plus, size: 18),
              label: const Text('Add medication'),
            );
          }
          final item = items[index];
          return Card(
            child: ListTile(
              leading: const Icon(LucideIcons.pill),
              title: Text(item.medicineName),
              subtitle: Text('${item.dosage} · ${item.frequency}'),
              trailing: IconButton(
                icon: const Icon(LucideIcons.trash2),
                onPressed: () =>
                    ref.read(healthRepositoryProvider).deleteMedication(item.id),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _RecordsTab extends ConsumerWidget {
  const _RecordsTab({required this.petId});

  final String petId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncGate<List<HealthRecord>>(
      value: ref.watch(healthRecordsProvider),
      empty: EmptyState(
        icon: LucideIcons.stethoscope,
        title: 'No health records',
        message: 'Record vet visits and observations.',
        actionLabel: 'Add record',
        onAction: () => _showAddSheet(context, petId, 2),
      ),
      builder: (items) => ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          100,
        ),
        itemCount: items.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          if (index == items.length) {
            return OutlinedButton.icon(
              onPressed: () => _showAddSheet(context, petId, 2),
              icon: const Icon(LucideIcons.plus, size: 18),
              label: const Text('Add record'),
            );
          }
          final item = items[index];
          return Card(
            child: ListTile(
              leading: const Icon(LucideIcons.stethoscope),
              title: Text(item.description.isEmpty ? item.recordType : item.description),
              subtitle: Text(
                item.recordDate?.formatDate() ?? item.recordType,
              ),
              trailing: IconButton(
                icon: const Icon(LucideIcons.trash2),
                onPressed: () => ref
                    .read(healthRepositoryProvider)
                    .deleteHealthRecord(item.id),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WeightTab extends ConsumerWidget {
  const _WeightTab({required this.petId});

  final String petId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AsyncGate<List<WeightRecord>>(
      value: ref.watch(weightRecordsProvider),
      empty: EmptyState(
        icon: LucideIcons.scale,
        title: 'No weights',
        message: 'Track weight changes over time.',
        actionLabel: 'Add weight',
        onAction: () => _showAddSheet(context, petId, 3),
      ),
      builder: (items) => ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          100,
        ),
        itemCount: items.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          if (index == items.length) {
            return OutlinedButton.icon(
              onPressed: () => _showAddSheet(context, petId, 3),
              icon: const Icon(LucideIcons.plus, size: 18),
              label: const Text('Add weight'),
            );
          }
          final item = items[index];
          return Card(
            child: ListTile(
              leading: const Icon(LucideIcons.scale),
              title: Text('${item.weight} kg'),
              subtitle: Text(item.recordDate?.formatDate() ?? 'Today'),
              trailing: IconButton(
                icon: const Icon(LucideIcons.trash2),
                onPressed: () =>
                    ref.read(healthRepositoryProvider).deleteWeightRecord(item.id),
              ),
            ),
          );
        },
      ),
    );
  }
}

void _showAddSheet(BuildContext context, String petId, int tab) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.lg,
        bottom: MediaQuery.of(sheetContext).viewInsets.bottom + AppSpacing.lg,
      ),
      child: _AddHealthForm(petId: petId, tab: tab),
    ),
  );
}

class _AddHealthForm extends ConsumerStatefulWidget {
  const _AddHealthForm({required this.petId, required this.tab});

  final String petId;
  final int tab;

  @override
  ConsumerState<_AddHealthForm> createState() => _AddHealthFormState();
}

class _AddHealthFormState extends ConsumerState<_AddHealthForm> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _second = TextEditingController();
  final _notes = TextEditingController();
  bool _reminder = false;

  @override
  void dispose() {
    _name.dispose();
    _second.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titles = <String>[
      'Add vaccination',
      'Add medication',
      'Add health record',
      'Add weight',
    ];
    final firstLabels = <String>[
      'Vaccine name',
      'Medicine name',
      'Record type',
      'Weight (kg)',
    ];
    final secondLabels = <String>[
      'Next due in days',
      'Dosage / frequency',
      'Description',
      'Notes',
    ];

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(titles[widget.tab], style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.lg),
          TextFormField(
            controller: _name,
            decoration: InputDecoration(labelText: firstLabels[widget.tab]),
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Required'
                : null,
          ),
          const SizedBox(height: AppSpacing.md),
          TextFormField(
            controller: _second,
            decoration: InputDecoration(labelText: secondLabels[widget.tab]),
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Required'
                : null,
          ),
          if (widget.tab == 3) ...[
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _notes,
              decoration: const InputDecoration(labelText: 'Notes (optional)'),
            ),
          ] else if (widget.tab == 1) ...[
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Reminder enabled'),
              value: _reminder,
              onChanged: (value) => setState(() => _reminder = value),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            onPressed: _save,
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(healthRepositoryProvider);
    final now = DateTime.now();
    final id = IdGenerator.newId();
    final name = _name.text.trim();
    final second = _second.text.trim();

    switch (widget.tab) {
      case 0:
        final days = int.tryParse(second) ?? 365;
        await repo.saveVaccination(
          Vaccination(
            id: id,
            petId: widget.petId,
            vaccineName: name,
            status: 'completed',
            dateAdministered: now,
            nextDueDate: now.add(Duration(days: days)),
            createdAt: now,
            updatedAt: now,
            syncStatus: SyncStatus.pending,
            deletedAt: null,
          ),
        );
      case 1:
        final parts = second.split(RegExp(r'[/·,]'));
        await repo.saveMedication(
          Medication(
            id: id,
            petId: widget.petId,
            medicineName: name,
            dosage: parts.isNotEmpty ? parts.first.trim() : second,
            frequency: parts.length > 1 ? parts[1].trim() : 'As needed',
            startDate: now,
            endDate: null,
            notes: null,
            reminderEnabled: _reminder,
            reminderTimes: _reminder ? const ['08:00'] : const [],
            createdAt: now,
            updatedAt: now,
            syncStatus: SyncStatus.pending,
            deletedAt: null,
          ),
        );
      case 2:
        await repo.saveHealthRecord(
          HealthRecord(
            id: id,
            petId: widget.petId,
            recordType: name,
            description: second,
            doctorNotes: null,
            recordDate: now,
            attachmentUrl: null,
            createdAt: now,
            updatedAt: now,
            syncStatus: SyncStatus.pending,
            deletedAt: null,
          ),
        );
      case 3:
        await repo.saveWeightRecord(
          WeightRecord(
            id: id,
            petId: widget.petId,
            weight: double.tryParse(name) ?? 0,
            recordDate: now,
            notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
            createdAt: now,
            updatedAt: now,
            syncStatus: SyncStatus.pending,
            deletedAt: null,
          ),
        );
    }

    if (mounted) Navigator.pop(context);
  }
}
