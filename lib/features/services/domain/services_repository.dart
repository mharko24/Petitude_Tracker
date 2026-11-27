import '../domain/service_place.dart';

abstract interface class ServicesRepository {
  Stream<List<ServicePlace>> watchClinics({String query = ''});

  Future<void> save(ServicePlace place);
}
