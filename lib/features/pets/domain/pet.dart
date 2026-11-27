import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/domain/sync_status.dart';

part 'pet.freezed.dart';
part 'pet.g.dart';

@freezed
abstract class Pet with _$Pet {
  const factory Pet({
    required String id,
    @JsonKey(name: 'owner_id') required String ownerId,
    required String name,
    required String species,
    required String breed,
    required String gender,
    DateTime? birthday,
    required double weight,
    required String color,
    required String notes,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
    @JsonKey(name: 'sync_status') required SyncStatus syncStatus,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
  }) = _Pet;

  factory Pet.fromJson(Map<String, dynamic> json) => _$PetFromJson(json);
}

extension PetX on Pet {
  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    return parts.first.substring(0, parts.first.length.clamp(1, 2)).toUpperCase();
  }

  String get ageLabel {
    final birthdayValue = birthday;
    if (birthdayValue == null) return 'Age unknown';
    final now = DateTime.now();
    var years = now.year - birthdayValue.year;
    if (now.month < birthdayValue.month ||
        (now.month == birthdayValue.month && now.day < birthdayValue.day)) {
      years--;
    }
    if (years < 0) return 'Age unknown';
    return years == 0 ? 'Under 1 year' : '$years year${years == 1 ? '' : 's'}';
  }
}
