import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/tables.dart';
import '../../../core/domain/sync_status.dart';
import '../../../core/state/data_changes.dart';
import '../domain/pet.dart';
import '../domain/pet_repository.dart';

final class PetRepositoryImpl implements PetRepository {
  const PetRepositoryImpl(this._db, this._ref);

  final AppDatabase _db;
  final Ref _ref;

  SimpleSelectStatement<Pets, PetRow> _query({String? ownerId}) {
    final query = _db.select(_db.pets)..where((row) => row.deletedAt.isNull());
    if (ownerId != null) {
      query.where((row) => row.ownerId.equals(ownerId));
    }
    return query..orderBy([(row) => OrderingTerm.desc(row.updatedAt)]);
  }

  @override
  Stream<List<Pet>> watchPets({String? ownerId}) =>
      _query(ownerId: ownerId).watch().map((rows) => rows.map(_map).toList());

  @override
  Future<Pet?> find(String id) async {
    final row = await (_db.select(_db.pets)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _map(row);
  }

  @override
  Future<void> save(Pet pet) async {
    final now = DateTime.now();
    await _db.into(_db.pets).insert(
          PetsCompanion(
            id: Value(pet.id),
            ownerId: Value(pet.ownerId),
            name: Value(pet.name),
            species: Value(pet.species),
            breed: Value(pet.breed),
            gender: Value(pet.gender),
            birthday: Value(pet.birthday),
            weight: Value(pet.weight),
            color: Value(pet.color),
            notes: Value(pet.notes),
            imageUrl: Value(pet.imageUrl),
            createdAt: Value(pet.createdAt),
            updatedAt: Value(now),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync('pets', pet.id, jsonEncode(pet.toJson()));
    notifyDataChanged(_ref);
  }

  @override
  Future<void> delete(String id) async {
    final now = DateTime.now();
    await (_db.update(_db.pets)..where((t) => t.id.equals(id))).write(
      PetsCompanion(
        updatedAt: Value(now),
        syncStatus: Value(SyncStatus.deleted.value),
        deletedAt: Value(now),
      ),
    );
    await _db.enqueueSync('pets', id, '{}', status: 'delete');
    notifyDataChanged(_ref);
  }

  Pet _map(PetRow row) => Pet(
        id: row.id,
        ownerId: row.ownerId,
        name: row.name,
        species: row.species,
        breed: row.breed,
        gender: row.gender,
        birthday: row.birthday,
        weight: row.weight,
        color: row.color,
        notes: row.notes,
        imageUrl: row.imageUrl,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        syncStatus: SyncStatus.fromValue(row.syncStatus),
        deletedAt: row.deletedAt,
      );
}
