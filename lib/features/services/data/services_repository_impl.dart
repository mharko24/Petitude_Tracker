import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/sync_status.dart';
import '../../../core/state/data_changes.dart';
import '../domain/service_place.dart';
import '../domain/services_repository.dart';

final class ServicesRepositoryImpl implements ServicesRepository {
  const ServicesRepositoryImpl(this._db, this._ref);

  final AppDatabase _db;
  final Ref _ref;

  @override
  Stream<List<ServicePlace>> watchClinics({String query = ''}) {
    final needle = query.trim().toLowerCase();
    return _db.select(_db.veterinaryClinics).watch().map(
          (rows) => rows
              .where((row) {
                if (row.deletedAt != null) return false;
                if (needle.isEmpty) return true;
                return row.clinicName.toLowerCase().contains(needle) ||
                    (row.address ?? '').toLowerCase().contains(needle);
              })
              .map(_map)
              .toList(),
        );
  }

  @override
  Future<void> save(ServicePlace place) async {
    await _db.into(_db.veterinaryClinics).insert(
          VeterinaryClinicsCompanion(
            id: Value(place.id),
            clinicName: Value(place.name),
            contactNumber: Value(place.contactNumber),
            email: const Value(null),
            address: Value(place.address),
            latitude: Value(place.latitude),
            longitude: Value(place.longitude),
            emergencySupported: Value(place.emergencySupported),
            rating: Value(place.rating),
            placeId: const Value(null),
            createdAt: Value(DateTime.now()),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(SyncStatus.pending.value),
            deletedAt: const Value(null),
          ),
          mode: InsertMode.replace,
        );
    notifyDataChanged(_ref);
  }

  ServicePlace _map(ClinicRow row) => ServicePlace(
        id: row.id,
        name: row.clinicName,
        type: 'clinic',
        address: row.address,
        contactNumber: row.contactNumber,
        latitude: row.latitude,
        longitude: row.longitude,
        rating: row.rating,
        emergencySupported: row.emergencySupported,
      );
}
