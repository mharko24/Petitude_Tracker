abstract final class Routes {
  static const String splash = '/splash';
  static const String dashboard = '/dashboard';
  static const String pets = '/pets';
  static const String petNew = '/pets/new';
  static const String petDetail = '/pets/:id';
  static const String petEdit = '/pets/:id/edit';
  static const String petSounds = '/pets/:id/sounds';
  static const String health = '/health';
  static const String reports = '/reports';
  static const String assistant = '/assistant';
  static const String behavior = '/behavior';
  static const String mood = '/mood';
  static const String food = '/food';
  static const String clinics = '/clinics';
  static const String settings = '/settings';

  static String petDetailPath(String id) => '/pets/$id';

  static String petEditPath(String id) => '/pets/$id/edit';

  static String petSoundsPath(String id) => '/pets/$id/sounds';
}
