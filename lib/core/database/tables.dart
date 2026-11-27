import 'package:drift/drift.dart';

/// Columns present on every synced table in backend/migrations/001_init.sql.
mixin SyncColumns on Table {
  TextColumn get id => text()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  TextColumn get syncStatus =>
      text().withDefault(const Constant('pending'))();

  DateTimeColumn get deletedAt => dateTime().nullable()();
}

@DataClassName('UserRow')
class Users extends Table with SyncColumns {
  TextColumn get googleId => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get displayName => text().withDefault(const Constant(''))();
  TextColumn get avatarUrl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PetRow')
class Pets extends Table with SyncColumns {
  TextColumn get ownerId => text()();
  TextColumn get name => text().withDefault(const Constant(''))();
  TextColumn get species => text().withDefault(const Constant('dog'))();
  TextColumn get breed => text().withDefault(const Constant(''))();
  TextColumn get gender => text().withDefault(const Constant('unknown'))();
  DateTimeColumn get birthday => dateTime().nullable()();
  RealColumn get weight => real().withDefault(const Constant(0))();
  TextColumn get color => text().withDefault(const Constant(''))();
  TextColumn get notes => text().withDefault(const Constant(''))();
  TextColumn get imageUrl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('HealthRecordRow')
class PetHealthRecords extends Table with SyncColumns {
  TextColumn get petId => text()();
  TextColumn get recordType => text().withDefault(const Constant('checkup'))();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get doctorNotes => text().nullable()();
  DateTimeColumn get recordDate => dateTime().nullable()();
  TextColumn get attachmentUrl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('VaccinationRow')
class Vaccinations extends Table with SyncColumns {
  TextColumn get petId => text()();
  TextColumn get vaccineName => text().withDefault(const Constant(''))();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get dateAdministered => dateTime().nullable()();
  DateTimeColumn get nextDueDate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MedicationRow')
class Medications extends Table with SyncColumns {
  TextColumn get petId => text()();
  TextColumn get medicineName => text().withDefault(const Constant(''))();
  TextColumn get dosage => text().withDefault(const Constant(''))();
  TextColumn get frequency => text().withDefault(const Constant(''))();
  DateTimeColumn get startDate => dateTime().nullable()();
  DateTimeColumn get endDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get reminderEnabled =>
      boolean().withDefault(const Constant(false))();
  TextColumn get reminderTimes => text().withDefault(const Constant('[]'))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('WeightRecordRow')
class WeightRecords extends Table with SyncColumns {
  TextColumn get petId => text()();
  RealColumn get weight => real().withDefault(const Constant(0))();
  DateTimeColumn get recordDate => dateTime().nullable()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('BehaviorLogRow')
class BehaviorLogs extends Table with SyncColumns {
  TextColumn get petId => text()();
  TextColumn get activityType => text().withDefault(const Constant('mood'))();
  TextColumn get details => text().withDefault(const Constant('{}'))();
  DateTimeColumn get loggedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('FoodAnalysisRow')
class FoodAnalyses extends Table with SyncColumns {
  @override
  String get tableName => 'food_analysis';

  TextColumn get petId => text()();
  TextColumn get productName => text().withDefault(const Constant(''))();
  IntColumn get foodScore => integer().nullable()();
  TextColumn get riskLevel => text().nullable()();
  TextColumn get analysisResult => text().withDefault(const Constant('{}'))();
  TextColumn get imageUrl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('MoodAnalysisRow')
class MoodAnalyses extends Table with SyncColumns {
  @override
  String get tableName => 'mood_analysis';

  TextColumn get petId => text()();
  TextColumn get mood => text().withDefault(const Constant('relaxed'))();
  IntColumn get moodScore => integer().nullable()();
  RealColumn get confidenceScore => real().nullable()();
  TextColumn get analysisResult => text().withDefault(const Constant('{}'))();
  TextColumn get imageUrl => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AiConversationRow')
class AiConversations extends Table with SyncColumns {
  TextColumn get userId => text()();
  TextColumn get petId => text().nullable()();
  TextColumn get question => text().withDefault(const Constant(''))();
  TextColumn get response => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AppointmentRow')
class Appointments extends Table with SyncColumns {
  TextColumn get userId => text()();
  TextColumn get petId => text()();
  TextColumn get clinicId => text().nullable()();
  TextColumn get clinicName => text().withDefault(const Constant(''))();
  TextColumn get appointmentType =>
      text().withDefault(const Constant('consultation'))();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get appointmentDate => dateTime().nullable()();
  TextColumn get remarks => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ServiceProviderRow')
class PetServiceProviders extends Table with SyncColumns {
  TextColumn get businessName => text().withDefault(const Constant(''))();
  TextColumn get serviceType => text().withDefault(const Constant('clinic'))();
  TextColumn get contactNumber => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get address => text().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get businessHours => text().withDefault(const Constant('{}'))();
  RealColumn get rating => real().nullable()();
  TextColumn get verificationStatus =>
      text().withDefault(const Constant('unverified'))();
  TextColumn get photoUrl => text().nullable()();
  TextColumn get placeId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ClinicRow')
class VeterinaryClinics extends Table with SyncColumns {
  TextColumn get clinicName => text().withDefault(const Constant(''))();
  TextColumn get contactNumber => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get address => text().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  BoolColumn get emergencySupported =>
      boolean().withDefault(const Constant(false))();
  RealColumn get rating => real().nullable()();
  TextColumn get placeId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('PetCallSoundRow')
class PetCallSounds extends Table with SyncColumns {
  TextColumn get petId => text()();
  TextColumn get name => text().withDefault(const Constant('Call'))();
  TextColumn get localPath => text()();
  TextColumn get mimeType => text().withDefault(const Constant('audio/m4a'))();
  IntColumn get durationMs => integer().nullable()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SyncQueueRow')
class SyncQueueItems extends Table {
  TextColumn get id => text()();
  TextColumn get entityKey => text()();
  TextColumn get remoteId => text().nullable()();
  TextColumn get payload => text().withDefault(const Constant('{}'))();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// Local-only key/value store used for the active account. It is not a cloud
/// table and therefore intentionally absent from the backend migration.
@DataClassName('AppSettingRow')
class AppSettings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}
