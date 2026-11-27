import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/utils/date_time_x.dart';
import '../../../../core/widgets/async_gate.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/pet_avatar.dart';
import '../../../pets/domain/pet.dart';

class PetDetailScreen extends ConsumerWidget {
  const PetDetailScreen({super.key, required this.petId});

  final String petId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petsAsync = ref.watch(petsProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pet profile'),
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.go(Routes.pets),
        ),
      ),
      body: AsyncGate<List<Pet>>(
        value: petsAsync,
        empty: const EmptyState(
          icon: LucideIcons.pawPrint,
          title: 'No pets yet',
          message: 'Add a pet before opening a profile.',
        ),
        builder: (pets) {
          Pet? pet;
          for (final candidate in pets) {
            if (candidate.id == petId) {
              pet = candidate;
              break;
            }
          }
          if (pet == null) {
            return const EmptyState(
              icon: LucideIcons.search,
              title: 'Pet not found',
              message: 'This profile may have been removed.',
            );
          }
          return _Profile(pet: pet, ref: ref);
        },
      ),
    );
  }
}

class _Profile extends StatelessWidget {
  const _Profile({required this.pet, required this.ref});

  final Pet pet;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
            child: Row(
              children: [
                PetAvatar(
                  initials: pet.initials,
                  imageUrl: pet.imageUrl,
                  radius: 40,
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(pet.name, style: theme.textTheme.headlineSmall),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        '${pet.breed.isEmpty ? pet.species : pet.breed} · ${pet.ageLabel}',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              children: [
                _InfoRow(label: 'Species', value: pet.species),
                _InfoRow(label: 'Gender', value: pet.gender),
                _InfoRow(label: 'Weight', value: '${pet.weight} kg'),
                _InfoRow(label: 'Color', value: pet.color.isEmpty ? '—' : pet.color),
                _InfoRow(
                  label: 'Birthday',
                  value: pet.birthday?.formatDate() ?? 'Unknown',
                ),
                _InfoRow(label: 'Notes', value: pet.notes.isEmpty ? '—' : pet.notes),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => context.go(Routes.petEditPath(pet.id)),
                icon: const Icon(LucideIcons.edit3, size: 18),
                label: const Text('Edit'),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _delete(context),
                icon: const Icon(LucideIcons.trash2, size: 18),
                label: const Text('Delete'),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        ListTile(
          leading: const Icon(LucideIcons.heartPulse),
          title: const Text('Health timeline'),
          subtitle: const Text('Vaccinations, medications and visits'),
          trailing: const Icon(LucideIcons.chevronRight),
          onTap: () {
            ref.read(activePetIdProvider.notifier).state = pet.id;
            context.go(Routes.health);
          },
        ),
        ListTile(
          leading: const Icon(LucideIcons.activity),
          title: const Text('Behavior log'),
          subtitle: const Text('Feeding, exercise and mood'),
          trailing: const Icon(LucideIcons.chevronRight),
          onTap: () {
            ref.read(activePetIdProvider.notifier).state = pet.id;
            context.go(Routes.behavior);
          },
        ),
        ListTile(
          leading: const Icon(LucideIcons.mic),
          title: const Text('Call sounds'),
          subtitle: const Text('Record and play custom pet calls'),
          trailing: const Icon(LucideIcons.chevronRight),
          onTap: () => context.go(Routes.petSoundsPath(pet.id)),
        ),
      ],
    );
  }

  Future<void> _delete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Delete ${pet.name}?'),
        content: const Text('The profile will be queued for removal.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(petRepositoryProvider).delete(pet.id);
    if (context.mounted) context.go(Routes.pets);
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 100, child: Text(label)),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
