# Architecture

## Product decisions

- Offline-first is the default: every read comes from Drift/SQLite and every write commits locally before any future cloud call.
- No login screen. A local account (`local-account`) is created at startup and stored in `app_settings` under `active_account_id`.
- The first screen is Dashboard after a short Splash. Google Sign-In is a seam, not a dependency.
- Cloud AI, maps, reminders and sync are represented by interfaces with no-op implementations. They can be replaced without changing feature code.

## Layers

```text
lib/
  core/
    constants/        Colors and spacing tokens.
    database/         Drift tables and AppDatabase.
    di/               Riverpod providers and app-wide seams.
    domain/           Shared enums such as SyncStatus.
    router/           Go Router routes, shell and splash.
    services/         Auth gateway and reminder scheduler interfaces.
    state/            dataRevisionProvider for cache invalidation.
    sync/             Queue entry, queue repository and sync engine seam.
    theme/            Material 3 theme.
    utils/            IDs and date helpers.
    widgets/          Shared UI widgets.
  features/
    accounts/         Local account entity and repository.
    analysis/         Manual mood/food records and analyzer seams.
    behavior/         Behavior logs and quick logging UI.
    clinics/          Clinic finder screen.
    dashboard/        Summary builder, providers and Dashboard UI.
    health/           Vaccinations, medications, records and weights.
    pets/             Pet CRUD, profile and list UI.
    services/         Clinic repository and providers.
    settings/         Account, sync and future-placeholder settings.
```

## Data flow

1. `main()` opens `AppDatabase`, ensures the local account exists, reads `active_account_id`, and overrides `appDatabaseProvider` / `activeAccountIdProvider`.
2. Feature providers build repositories with the active `Ref`. Repositories return Drift streams so the UI rebuilds automatically.
3. Every repository write sets `sync_status = pending`, inserts a row into `sync_queue_items`, and calls `notifyDataChanged(ref)`.
4. `dataRevisionProvider` invalidates dashboard summaries and the pending-sync badge without coupling data code to widgets.
5. `NoOpSyncEngine` currently reads the queue but does not send anything. A real engine can implement `SyncEngine` and call `markSynced(id)` after a successful upload.

## Schema source

Drift tables mirror `D:\Project\Pettitude Tracker\backend\migrations\001_init.sql` instead of inventing new tables. `app_settings` and `sync_queue_items` are local-only additions. Do not rename or recreate the backend-backed tables without a migration.

## Generated code

Freezed, Json Serializable and Drift generate `*.freezed.dart`, `*.g.dart` and `app_database.g.dart`. Never edit generated files. Regenerate with:

```text
dart run build_runner build
```

Verify with:

```text
flutter analyze
flutter test
```

## Future seams

- `GoogleAuthGateway`: replace `OfflineAuthGateway`; insert real accounts into `users`, then call `AppDatabase.setActiveAccount(id)`.
- `SyncEngine`: replace `NoOpSyncEngine`; reconcile on `updated_at`, honor `deleted` status, and retry failed queue rows.
- `ReminderScheduler`: replace `NoOpReminderScheduler`; schedule from `Medication.reminderTimes`.
- Analyzers: connect image picking and a cloud endpoint; keep manual record forms as offline fallback.
- Clinic finder: connect a maps/places provider and persist `place_id` on clinics.
