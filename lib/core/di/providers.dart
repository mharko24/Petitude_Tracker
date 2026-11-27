import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/media/local_media_store.dart';
import '../../core/services/google_auth_gateway.dart';
import '../../core/services/reminder_scheduler.dart';
import '../../core/state/data_changes.dart';
import '../../core/sync/sync_engine.dart';
import '../../core/sync/sync_queue_repository.dart';
import '../../core/sync/sync_queue_repository_impl.dart';
import '../../features/accounts/data/account_repository_impl.dart';
import '../../features/accounts/domain/account.dart';
import '../../features/accounts/domain/account_repository.dart';
import '../../features/analysis/data/analysis_repository_impl.dart';
import '../../features/analysis/domain/analysis_repository.dart';
import '../../features/behavior/data/behavior_repository_impl.dart';
import '../../features/behavior/domain/behavior_repository.dart';
import '../../features/health/data/health_repository_impl.dart';
import '../../features/health/domain/health_repository.dart';
import '../../features/pets/data/pet_repository_impl.dart';
import '../../features/pets/domain/pet.dart';
import '../../features/pets/domain/pet_repository.dart';
import '../../features/services/data/services_repository_impl.dart';
import '../../features/services/domain/services_repository.dart';

/// Overridden with the opened database in main() before the app starts.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  throw UnimplementedError('appDatabaseProvider must be overridden in main()');
});

/// Switching this id swaps every repository query to another local account.
/// Google Sign-In can update it later without changing feature code.
final activeAccountIdProvider = StateProvider<String>(
  (ref) => AppDatabase.localAccountId,
);

final activePetIdProvider = StateProvider<String?>((ref) => null);

final accountRepositoryProvider = Provider<AccountRepository>((ref) {
  return AccountRepositoryImpl(ref.watch(appDatabaseProvider), ref);
});

final petRepositoryProvider = Provider<PetRepository>((ref) {
  return PetRepositoryImpl(ref.watch(appDatabaseProvider), ref);
});

final healthRepositoryProvider = Provider<HealthRepository>((ref) {
  return HealthRepositoryImpl(ref.watch(appDatabaseProvider), ref);
});

final behaviorRepositoryProvider = Provider<BehaviorRepository>((ref) {
  return BehaviorRepositoryImpl(ref.watch(appDatabaseProvider), ref);
});

final analysisRepositoryProvider = Provider<AnalysisRepository>((ref) {
  return AnalysisRepositoryImpl(ref.watch(appDatabaseProvider), ref);
});

final servicesRepositoryProvider = Provider<ServicesRepository>((ref) {
  return ServicesRepositoryImpl(ref.watch(appDatabaseProvider), ref);
});

final localMediaStoreProvider = Provider<LocalMediaStore>((ref) {
  return const LocalMediaStore();
});

final aiBaseUrlProvider = FutureProvider<String>((ref) {
  return ref.watch(appDatabaseProvider).readAiBaseUrl();
});

final syncQueueRepositoryProvider = Provider<SyncQueueRepository>((ref) {
  return SyncQueueRepositoryImpl(ref.watch(appDatabaseProvider));
});

final syncEngineProvider = Provider<SyncEngine>((ref) {
  return NoOpSyncEngine(ref.watch(syncQueueRepositoryProvider));
});

final reminderSchedulerProvider = Provider<ReminderScheduler>((ref) {
  return const NoOpReminderScheduler();
});

final authGatewayProvider = Provider<GoogleAuthGateway>((ref) {
  return OfflineAuthGateway(ref.watch(accountRepositoryProvider).watchAccounts());
});

final accountsProvider = StreamProvider<List<Account>>((ref) {
  return ref.watch(accountRepositoryProvider).watchAccounts();
});

final petsProvider = StreamProvider<List<Pet>>((ref) {
  return ref.watch(petRepositoryProvider).watchPets(
        ownerId: ref.watch(activeAccountIdProvider),
      );
});

final selectedPetProvider = Provider<Pet?>((ref) {
  final pets = ref.watch(petsProvider).valueOrNull ?? const <Pet>[];
  if (pets.isEmpty) return null;
  final selectedId = ref.watch(activePetIdProvider);
  for (final pet in pets) {
    if (pet.id == selectedId) return pet;
  }
  return pets.first;
});

final pendingSyncCountProvider = FutureProvider<int>((ref) {
  ref.watch(dataRevisionProvider);
  return ref.watch(syncEngineProvider).pendingCount();
});
