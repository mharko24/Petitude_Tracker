import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/sync_status.dart';

part 'pet_call_sound.freezed.dart';
part 'pet_call_sound.g.dart';

@freezed
abstract class PetCallSound with _$PetCallSound {
  const factory PetCallSound({
    required String id,
    @JsonKey(name: 'pet_id') required String petId,
    required String name,
    @JsonKey(name: 'local_path') required String localPath,
    @JsonKey(name: 'mime_type') required String mimeType,
    @JsonKey(name: 'duration_ms') int? durationMs,
    @JsonKey(name: 'is_favorite') required bool isFavorite,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'sync_status') required SyncStatus syncStatus,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
  }) = _PetCallSound;

  factory PetCallSound.fromJson(Map<String, dynamic> json) =>
      _$PetCallSoundFromJson(json);
}
