import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/utils/id_generator.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Users,
    Pets,
    PetHealthRecords,
    Vaccinations,
    Medications,
    WeightRecords,
    BehaviorLogs,
    FoodAnalyses,
    MoodAnalyses,
    AiConversations,
    Appointments,
    PetServiceProviders,
    VeterinaryClinics,
    PetCallSounds,
    SyncQueueItems,
    AppSettings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  static const String localAccountId = 'local-account';
  static const String _activeAccountKey = 'active_account_id';
  static const String _aiBaseUrlKey = 'ai_base_url';
  static const String defaultAiBaseUrl =
      'https://petitude-tracker-api.pudizan.duckdns.org';

  static Future<AppDatabase> open({String? fileName}) async {
    final directory = await getApplicationDocumentsDirectory();
    final path = p.join(directory.path, fileName ?? 'pettitude.sqlite');
    return AppDatabase(NativeDatabase(File(path)));
  }

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _createIndexes();
        },
        onUpgrade: (m, from, to) async {
          if (from < 1) {
            await m.createAll();
            await _createIndexes();
            return;
          }
          if (from < 2) {
            await m.createTable(petCallSounds);
            await customStatement(
              'CREATE INDEX IF NOT EXISTS idx_pet_call_sounds_pet_updated_at ON pet_call_sounds (pet_id, updated_at)',
            );
          }
        },
      );

  Future<void> _createIndexes() async {
    const statements = <String>[
      'CREATE INDEX IF NOT EXISTS idx_users_email ON users (email)',
      'CREATE INDEX IF NOT EXISTS idx_pets_owner_updated_at ON pets (owner_id, updated_at)',
      'CREATE INDEX IF NOT EXISTS idx_health_pet_updated_at ON pet_health_records (pet_id, updated_at)',
      'CREATE INDEX IF NOT EXISTS idx_vaccinations_pet_updated_at ON vaccinations (pet_id, updated_at)',
      'CREATE INDEX IF NOT EXISTS idx_medications_pet_updated_at ON medications (pet_id, updated_at)',
      'CREATE INDEX IF NOT EXISTS idx_weights_pet_updated_at ON weight_records (pet_id, updated_at)',
      'CREATE INDEX IF NOT EXISTS idx_behavior_pet_updated_at ON behavior_logs (pet_id, updated_at)',
      'CREATE INDEX IF NOT EXISTS idx_food_pet_updated_at ON food_analysis (pet_id, updated_at)',
      'CREATE INDEX IF NOT EXISTS idx_mood_pet_updated_at ON mood_analysis (pet_id, updated_at)',
      'CREATE INDEX IF NOT EXISTS idx_pet_call_sounds_pet_updated_at ON pet_call_sounds (pet_id, updated_at)',
      'CREATE INDEX IF NOT EXISTS idx_appointments_pet_updated_at ON appointments (pet_id, updated_at)',
      'CREATE INDEX IF NOT EXISTS idx_sync_queue_status ON sync_queue_items (status)',
    ];
    for (final statement in statements) {
      await customStatement(statement);
    }
  }

  /// The app is usable before login, so a local account always exists.
  /// Multiple Google accounts can later be inserted into `users` and switched
  /// by rewriting the `active_account_id` setting.
  Future<String> ensureDefaultAccount() async {
    final active = await (select(appSettings)
          ..where((row) => row.key.equals(_activeAccountKey)))
        .getSingleOrNull();
    if (active != null) return active.value;

    await into(users).insert(
          UsersCompanion.insert(
            id: localAccountId,
            displayName: const Value('Local owner'),
          ),
          mode: InsertMode.insertOrIgnore,
        );

    await setActiveAccount(localAccountId);
    return localAccountId;
  }

  Future<String> readActiveAccountId() async {
    final row = await (select(appSettings)
          ..where((row) => row.key.equals(_activeAccountKey)))
        .getSingleOrNull();
    return row?.value ?? localAccountId;
  }

  Future<void> setActiveAccount(String accountId) async {
    await into(appSettings).insert(
      AppSettingsCompanion.insert(key: _activeAccountKey, value: accountId),
      mode: InsertMode.insertOrReplace,
    );
  }

  Future<String> readAiBaseUrl() async {
    final row = await (select(appSettings)
          ..where((row) => row.key.equals(_aiBaseUrlKey)))
        .getSingleOrNull();
    return row?.value ?? defaultAiBaseUrl;
  }

  Future<void> setAiBaseUrl(String value) async {
    final normalized = value.trim().replaceAll(RegExp(r'/+$'), '');
    await into(appSettings).insert(
      AppSettingsCompanion.insert(key: _aiBaseUrlKey, value: normalized),
      mode: InsertMode.insertOrReplace,
    );
  }

  Future<void> enqueueSync(
    String tableName,
    String recordId,
    String payload, {
    String status = 'pending',
  }) async {
    await into(syncQueueItems).insert(
      SyncQueueItemsCompanion.insert(
        id: IdGenerator.newId(),
        entityKey: tableName,
        remoteId: Value(recordId),
        payload: Value(payload),
        status: Value(status),
      ),
    );
  }
}
