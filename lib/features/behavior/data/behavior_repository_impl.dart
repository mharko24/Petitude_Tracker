import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/sync_status.dart';
import '../../../core/state/data_changes.dart';
import '../domain/behavior_log.dart';
import '../domain/behavior_repository.dart';

final class BehaviorRepositoryImpl implements BehaviorRepository {
  const BehaviorRepositoryImpl(this._db, this._ref);

  final AppDatabase _db;
  final Ref _ref;

  @override
  Stream<List<BehaviorLog>> watchLogs({String? petId}) {
    final query = _db.select(_db.behaviorLogs)
      ..where((row) => row.deletedAt.isNull());
    if (petId != null) {
      query.where((row) => row.petId.equals(petId));
    }
    query.orderBy([(row) => OrderingTerm.desc(row.loggedAt)]);
    return query.watch().map((rows) => rows.map(_map).toList());
  }

  @override
  Future<void> save(BehaviorLog log) async {
    await _db.into(_db.behaviorLogs).insert(
          BehaviorLogsCompanion(
            id: Value(log.id),
            petId: Value(log.petId),
            activityType: Value(log.activityType),
            details: Value(jsonEncode(log.details)),
            loggedAt: Value(log.loggedAt),
            createdAt: Value(log.createdAt),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync('behavior_logs', log.id, jsonEncode(log.toJson()));
    notifyDataChanged(_ref);
  }

  @override
  Future<void> delete(String id) async {
    final now = DateTime.now();
    await (_db.update(_db.behaviorLogs)..where((row) => row.id.equals(id)))
        .write(BehaviorLogsCompanion(
      updatedAt: Value(now),
      syncStatus: Value(SyncStatus.deleted.value),
      deletedAt: Value(now),
    ));
    await _db.enqueueSync('behavior_logs', id, '{}', status: 'delete');
    notifyDataChanged(_ref);
  }

  BehaviorLog _map(BehaviorLogRow row) => BehaviorLog(
        id: row.id,
        petId: row.petId,
        activityType: row.activityType,
        details: Map<String, dynamic>.from(
          jsonDecode(row.details) as Map<String, dynamic>,
        ),
        loggedAt: row.loggedAt,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        syncStatus: SyncStatus.fromValue(row.syncStatus),
        deletedAt: row.deletedAt,
      );
}
