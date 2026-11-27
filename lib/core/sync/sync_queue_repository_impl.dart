import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';
import '../../core/sync/sync_queue_entry.dart';
import '../../core/sync/sync_queue_repository.dart';

final class SyncQueueRepositoryImpl implements SyncQueueRepository {
  const SyncQueueRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<List<SyncQueueEntry>> watchPending() =>
      _db.select(_db.syncQueueItems).watch().map(
            (rows) => rows
                .where((row) => row.status == 'pending')
                .map(
                  (row) => SyncQueueEntry(
                    id: row.id,
                    tableName: row.entityKey,
                    remoteId: row.remoteId,
                    payload: Map<String, dynamic>.from(
                      jsonDecode(row.payload) as Map<String, dynamic>,
                    ),
                    status: row.status,
                    createdAt: row.createdAt,
                  ),
                )
                .toList(),
          );

  @override
  Future<void> enqueue({
    required String tableName,
    required String recordId,
    required Map<String, dynamic> payload,
  }) =>
      _db.enqueueSync(tableName, recordId, jsonEncode(payload));

  @override
  Future<void> markSynced(String id) async {
    await (_db.update(_db.syncQueueItems)..where((row) => row.id.equals(id)))
        .write(SyncQueueItemsCompanion(status: Value('synced')));
  }
}
