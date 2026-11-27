import '../domain/behavior_log.dart';

abstract interface class BehaviorRepository {
  Stream<List<BehaviorLog>> watchLogs({String? petId});

  Future<void> save(BehaviorLog log);

  Future<void> delete(String id);
}
