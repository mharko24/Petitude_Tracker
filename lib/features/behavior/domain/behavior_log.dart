import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/sync_status.dart';

part 'behavior_log.freezed.dart';
part 'behavior_log.g.dart';

@freezed
abstract class BehaviorLog with _$BehaviorLog {
  const factory BehaviorLog({
    required String id,
    @JsonKey(name: 'pet_id') required String petId,
    @JsonKey(name: 'activity_type') required String activityType,
    required Map<String, dynamic> details,
    @JsonKey(name: 'logged_at') required DateTime loggedAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'sync_status') required SyncStatus syncStatus,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
  }) = _BehaviorLog;

  factory BehaviorLog.fromJson(Map<String, dynamic> json) =>
      _$BehaviorLogFromJson(json);
}
