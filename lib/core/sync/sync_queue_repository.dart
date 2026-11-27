import '../../../core/sync/sync_queue_entry.dart';

abstract interface class SyncQueueRepository {
  Stream<List<SyncQueueEntry>> watchPending();

  Future<void> enqueue({
    required String tableName,
    required String recordId,
    required Map<String, dynamic> payload,
  });

  Future<void> markSynced(String id);
}
