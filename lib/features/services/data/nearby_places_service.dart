import 'dart:convert';

import 'package:http/http.dart' as http;

import '../domain/service_place.dart';

class NearbyPlacesService {
  const NearbyPlacesService();

  Future<List<ServicePlace>> fetchNearby({
    required double latitude,
    required double longitude,
    double radiusMeters = 5000,
  }) async {
    final query = '''
[out:json][timeout:20];
(
  nwr["amenity"="veterinary"](around:$radiusMeters,$latitude,$longitude);
  nwr["amenity"="pharmacy"](around:$radiusMeters,$latitude,$longitude);
  nwr["shop"="pet"](around:$radiusMeters,$latitude,$longitude);
);
out center 40;
''';
    final uri = Uri.https('overpass-api.de', '/api/interpreter', {'data': query});

    try {
      final response = await http
          .get(uri, headers: const {'User-Agent': 'PettitudeTracker/1.0'})
          .timeout(const Duration(seconds: 25));
      if (response.statusCode != 200) {
        return _samplePlaces(latitude, longitude);
      }
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final elements = decoded['elements'] as List<dynamic>? ?? const <dynamic>[];
      final places = <ServicePlace>[];
      for (final element in elements) {
        if (element is! Map<String, dynamic>) continue;
        final tags = element['tags'] as Map<dynamic, dynamic>?;
        final name = _tag(tags, 'name');
        if (name == null || name.isEmpty) continue;

        final lat = _coordinate(element['lat']) ??
            _coordinate((element['center'] as Map<dynamic, dynamic>?)?['lat']);
        final lng = _coordinate(element['lon']) ??
            _coordinate((element['center'] as Map<dynamic, dynamic>?)?['lon']);
        if (lat == null || lng == null) continue;

        final amenity = _tag(tags, 'amenity');
        final isClinic = amenity == 'veterinary';
        places.add(
          ServicePlace(
            id: 'osm-${element['type']}-${element['id']}',
            name: name,
            type: isClinic ? 'clinic' : 'store',
            address: _address(tags),
            contactNumber: _tag(tags, 'phone') ?? _tag(tags, 'contact:phone'),
            latitude: lat,
            longitude: lng,
            rating: null,
            emergencySupported: isClinic,
          ),
        );
      }
      if (places.isEmpty) return _samplePlaces(latitude, longitude);
      return places.take(30).toList();
    } catch (_) {
      return _samplePlaces(latitude, longitude);
    }
  }

  String? _tag(Map<dynamic, dynamic>? tags, String key) {
    final value = tags?[key];
    return value is String && value.trim().isNotEmpty ? value.trim() : null;
  }

  double? _coordinate(dynamic value) {
    if (value is num) return value.toDouble();
    return null;
  }

  String? _address(Map<dynamic, dynamic>? tags) {
    final parts = <String>[
      _tag(tags, 'addr:housenumber') ?? '',
      _tag(tags, 'addr:street') ?? '',
      _tag(tags, 'addr:city') ?? '',
    ].where((part) => part.isNotEmpty).toList();
    if (parts.isEmpty) return null;
    return parts.join(' ');
  }

  List<ServicePlace> _samplePlaces(double latitude, double longitude) {
    const samples = <Map<String, String>>[
      {'name': 'Nearby Vet Clinic', 'type': 'clinic'},
      {'name': 'Pettitude Pet Store', 'type': 'store'},
      {'name': 'Emergency Animal Care', 'type': 'clinic'},
      {'name': 'Paw Supplies', 'type': 'store'},
    ];
    final offsets = <List<double>>[
      [0.006, 0.007],
      [-0.005, 0.009],
      [0.011, -0.004],
      [-0.009, -0.008],
    ];
    return <ServicePlace>[
      for (var index = 0; index < samples.length; index++)
        ServicePlace(
          id: 'sample-$index',
          name: samples[index]['name']!,
          type: samples[index]['type']!,
          address: 'Sample nearby place',
          contactNumber: null,
          latitude: latitude + offsets[index][0],
          longitude: longitude + offsets[index][1],
          rating: null,
          emergencySupported: samples[index]['type'] == 'clinic',
        ),
    ];
  }
}
