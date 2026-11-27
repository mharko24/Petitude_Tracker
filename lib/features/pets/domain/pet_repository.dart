import '../domain/pet.dart';

abstract interface class PetRepository {
  Stream<List<Pet>> watchPets({String? ownerId});

  Future<Pet?> find(String id);

  Future<void> save(Pet pet);

  Future<void> delete(String id);
}
