import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/di/providers.dart';
import '../../data/location_service.dart';
import '../../data/nearby_places_service.dart';
import '../../domain/service_place.dart';

final clinicSearchProvider = StateProvider<String>((ref) => '');

final clinicsProvider = StreamProvider<List<ServicePlace>>((ref) {
  return ref
      .watch(servicesRepositoryProvider)
      .watchClinics(query: ref.watch(clinicSearchProvider));
});

final locationServiceProvider = Provider<LocationService>((ref) {
  return const LocationService();
});

final currentPositionProvider = FutureProvider<Position?>((ref) {
  return ref.watch(locationServiceProvider).currentPosition();
});

final nearbyPlacesServiceProvider = Provider<NearbyPlacesService>((ref) {
  return const NearbyPlacesService();
});

final nearbyPlacesProvider =
    FutureProvider.family<List<ServicePlace>, LatLng>((ref, center) {
  return ref.watch(nearbyPlacesServiceProvider).fetchNearby(
        latitude: center.latitude,
        longitude: center.longitude,
      );
});
