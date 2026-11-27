import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_queue_entry.freezed.dart';
part 'sync_queue_entry.g.dart';

@freezed
abstract class SyncQueueEntry with _$SyncQueueEntry {
  const factory SyncQueueEntry({
    required String id,
    @JsonKey(name: 'table_name') required String tableName,
    @JsonKey(name: 'remote_id') String? remoteId,
    required Map<String, dynamic> payload,
    required String status,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _SyncQueueEntry;

  factory SyncQueueEntry.fromJson(Map<String, dynamic> json) =>
      _$SyncQueueEntryFromJson(json);
}
