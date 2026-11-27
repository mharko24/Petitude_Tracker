import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_place.freezed.dart';
part 'service_place.g.dart';

@freezed
abstract class ServicePlace with _$ServicePlace {
  const factory ServicePlace({
    required String id,
    @JsonKey(name: 'clinic_name') required String name,
    @JsonKey(name: 'service_type') required String type,
    String? address,
    String? contactNumber,
    double? latitude,
    double? longitude,
    double? rating,
    @JsonKey(name: 'emergency_supported') required bool emergencySupported,
  }) = _ServicePlace;

  factory ServicePlace.fromJson(Map<String, dynamic> json) =>
      _$ServicePlaceFromJson(json);
}
