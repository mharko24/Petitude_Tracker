import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/widgets/async_gate.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/pet_avatar.dart';
import '../../../pets/domain/pet.dart';
import '../providers/pet_providers.dart';

class PetsListScreen extends ConsumerWidget {
  const PetsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petsAsync = ref.watch(petsProvider);
    final query = ref.watch(petSearchProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.sm,
          ),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Search pets',
              prefixIcon: Icon(LucideIcons.search),
            ),
            onChanged: (value) =>
                ref.read(petSearchProvider.notifier).state = value,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              onPressed: () => context.go(Routes.petNew),
              icon: const Icon(LucideIcons.plus, size: 18),
              label: const Text('Add pet'),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Expanded(
          child: AsyncGate<List<Pet>>(
            value: petsAsync,
            empty: EmptyState(
              icon: LucideIcons.pawPrint,
              title: 'No pets yet',
              message: 'Create a profile to start a health timeline.',
              actionLabel: 'Add a pet',
              onAction: () => context.go(Routes.petNew),
            ),
            builder: (pets) => _PetList(pets: _filter(pets, query)),
          ),
        ),
      ],
    );
  }

  List<Pet> _filter(List<Pet> pets, String query) {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) return pets;
    return pets
        .where(
          (pet) =>
              pet.name.toLowerCase().contains(needle) ||
              pet.breed.toLowerCase().contains(needle) ||
              pet.species.toLowerCase().contains(needle),
        )
        .toList();
  }
}

class _PetList extends ConsumerWidget {
  const _PetList({required this.pets});

  final List<Pet> pets;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (pets.isEmpty) {
      return const EmptyState(
        icon: LucideIcons.search,
        title: 'No matches',
        message: 'Try a different name, breed or species.',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        100,
      ),
      itemCount: pets.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final pet = pets[index];
        return Card(
          child: ListTile(
            leading: PetAvatar(initials: pet.initials, imageUrl: pet.imageUrl),
            title: Text(pet.name),
            subtitle: Text('${pet.breed} · ${pet.ageLabel}'),
            trailing: IconButton(
              icon: const Icon(LucideIcons.trash2),
              tooltip: 'Delete ${pet.name}',
              onPressed: () => _delete(context, ref, pet),
            ),
            onTap: () => context.go(Routes.petDetailPath(pet.id)),
          ),
        );
      },
    );
  }

  Future<void> _delete(BuildContext context, WidgetRef ref, Pet pet) async {
    await ref.read(petRepositoryProvider).delete(pet.id);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${pet.name} moved to trash')),
      );
    }
  }
}
