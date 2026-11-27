import '../../../core/domain/sync_status.dart';

class AiChatEntry {
  const AiChatEntry({
    required this.id,
    required this.userId,
    required this.petId,
    required this.question,
    required this.response,
    required this.createdAt,
  });

  final String id;
  final String userId;
  final String? petId;
  final String question;
  final String response;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'user_id': userId,
    'pet_id': petId,
    'question': question,
    'response': response,
    'created_at': createdAt.toIso8601String(),
    'updated_at': createdAt.toIso8601String(),
    'sync_status': SyncStatus.pending.value,
    'deleted_at': null,
  };
}

abstract interface class AiChatRepository {
  Stream<List<AiChatEntry>> watchHistory({String? petId});
  Future<void> save(AiChatEntry entry);
  Future<void> clear({String? petId});
}
