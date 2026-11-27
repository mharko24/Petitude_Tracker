// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_place.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServicePlace _$ServicePlaceFromJson(Map<String, dynamic> json) =>
    _ServicePlace(
      id: json['id'] as String,
      name: json['clinic_name'] as String,
      type: json['service_type'] as String,
      address: json['address'] as String?,
      contactNumber: json['contactNumber'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      rating: (json['rating'] as num?)?.toDouble(),
      emergencySupported: json['emergency_supported'] as bool,
    );

Map<String, dynamic> _$ServicePlaceToJson(_ServicePlace instance) =>
    <String, dynamic>{
      'id': instance.id,
      'clinic_name': instance.name,
      'service_type': instance.type,
      'address': instance.address,
      'contactNumber': instance.contactNumber,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'rating': instance.rating,
      'emergency_supported': instance.emergencySupported,
    };
