import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../../../features/pets/domain/pet.dart';

final petSearchProvider = StateProvider<String>((ref) => '');

final filteredPetsProvider = Provider<List<Pet>>((ref) {
  final pets = ref.watch(petsProvider).valueOrNull ?? const <Pet>[];
  final query = ref.watch(petSearchProvider).trim().toLowerCase();
  if (query.isEmpty) return pets;
  return pets
      .where(
        (pet) =>
            pet.name.toLowerCase().contains(query) ||
            pet.breed.toLowerCase().contains(query) ||
            pet.species.toLowerCase().contains(query),
      )
      .toList();
});
