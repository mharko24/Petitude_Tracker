import 'sync_queue_repository.dart';

abstract interface class SyncEngine {
  Future<int> pendingCount();

  Future<void> synchronize();
}

/// Cloud sync is intentionally not wired for the initial release. Local writes
/// still queue through [SyncQueueRepository], so a real engine can be added
/// without touching feature code.
final class NoOpSyncEngine implements SyncEngine {
  const NoOpSyncEngine(this._queue);

  final SyncQueueRepository _queue;

  @override
  Future<int> pendingCount() async => (await _queue.watchPending().first).length;

  @override
  Future<void> synchronize() async {}
}
