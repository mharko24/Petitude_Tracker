import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/sync_status.dart';
import '../../../core/state/data_changes.dart';
import '../domain/ai_chat.dart';

final class AiChatRepositoryImpl implements AiChatRepository {
  const AiChatRepositoryImpl(this._db, this._ref);

  final AppDatabase _db;
  final Ref _ref;

  @override
  Stream<List<AiChatEntry>> watchHistory({String? petId}) {
    final query = _db.select(_db.aiConversations)
      ..where((row) => row.deletedAt.isNull());
    if (petId != null) {
      query.where((row) => row.petId.equals(petId));
    }
    query.orderBy([(row) => OrderingTerm.asc(row.createdAt)]);
    return query.watch().map((rows) => rows.map(_map).toList());
  }

  @override
  Future<void> save(AiChatEntry entry) async {
    await _db
        .into(_db.aiConversations)
        .insert(
          AiConversationsCompanion(
            id: Value(entry.id),
            userId: Value(entry.userId),
            petId: Value(entry.petId),
            question: Value(entry.question),
            response: Value(entry.response),
            createdAt: Value(entry.createdAt),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync(
      'ai_conversations',
      entry.id,
      jsonEncode(entry.toJson()),
    );
    notifyDataChanged(_ref);
  }

  @override
  Future<void> clear({String? petId}) async {
    final query = _db.delete(_db.aiConversations);
    if (petId != null) {
      query.where((row) => row.petId.equals(petId));
    }
    await query.go();
    notifyDataChanged(_ref);
  }

  AiChatEntry _map(AiConversationRow row) => AiChatEntry(
    id: row.id,
    userId: row.userId,
    petId: row.petId,
    question: row.question,
    response: row.response,
    createdAt: row.createdAt,
  );
}
