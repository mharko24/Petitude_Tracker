import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/sync_status.dart';
import '../../../core/state/data_changes.dart';
import '../domain/pet_call_sound.dart';

abstract interface class CallSoundsRepository {
  Stream<List<PetCallSound>> watch({required String petId});

  Future<void> save(PetCallSound sound);

  Future<void> setFavorite(String id, {required bool isFavorite});

  Future<void> delete(String id);
}

final class CallSoundsRepositoryImpl implements CallSoundsRepository {
  const CallSoundsRepositoryImpl(this._db, this._ref);

  final AppDatabase _db;
  final Ref _ref;

  @override
  Stream<List<PetCallSound>> watch({required String petId}) {
    final query = _db.select(_db.petCallSounds)
      ..where((row) => row.deletedAt.isNull() & row.petId.equals(petId))
      ..orderBy([
        (row) => OrderingTerm.desc(row.isFavorite),
        (row) => OrderingTerm.desc(row.createdAt),
      ]);
    return query.watch().map((rows) => rows.map(_map).toList());
  }

  @override
  Future<void> save(PetCallSound sound) async {
    await _db.into(_db.petCallSounds).insert(
          PetCallSoundsCompanion(
            id: Value(sound.id),
            petId: Value(sound.petId),
            name: Value(sound.name),
            localPath: Value(sound.localPath),
            mimeType: Value(sound.mimeType),
            durationMs: Value(sound.durationMs),
            isFavorite: Value(sound.isFavorite),
            createdAt: Value(sound.createdAt),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync('pet_call_sounds', sound.id, jsonEncode(sound.toJson()));
    notifyDataChanged(_ref);
  }

  @override
  Future<void> setFavorite(String id, {required bool isFavorite}) async {
    await (_db.update(_db.petCallSounds)..where((row) => row.id.equals(id)))
        .write(
      PetCallSoundsCompanion(
        isFavorite: Value(isFavorite),
        updatedAt: Value(DateTime.now()),
        syncStatus: Value(SyncStatus.pending.value),
      ),
    );
    await _db.enqueueSync('pet_call_sounds', id, '{}');
    notifyDataChanged(_ref);
  }

  @override
  Future<void> delete(String id) async {
    final now = DateTime.now();
    await (_db.update(_db.petCallSounds)..where((row) => row.id.equals(id)))
        .write(
      PetCallSoundsCompanion(
        updatedAt: Value(now),
        syncStatus: Value(SyncStatus.deleted.value),
        deletedAt: Value(now),
      ),
    );
    await _db.enqueueSync('pet_call_sounds', id, '{}', status: 'delete');
    notifyDataChanged(_ref);
  }

  PetCallSound _map(PetCallSoundRow row) => PetCallSound(
        id: row.id,
        petId: row.petId,
        name: row.name,
        localPath: row.localPath,
        mimeType: row.mimeType,
        durationMs: row.durationMs,
        isFavorite: row.isFavorite,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        syncStatus: SyncStatus.fromValue(row.syncStatus),
        deletedAt: row.deletedAt,
      );
}
