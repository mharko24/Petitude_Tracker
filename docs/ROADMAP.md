# Initial Implementation Roadmap

## Phase 1 - Foundation (done)

- Flutter scaffold with Android/iOS targets.
- Offline Drift schema ported from the existing backend migration.
- Local account and active-account setting; no login required.
- Riverpod DI, Go Router shell, splash and Dashboard-first navigation.
- Pet CRUD, health records, behavior logs, manual mood/food entries and saved clinics.
- Sync queue writes and no-op seams for sync, auth, reminders and AI.
- Material 3 theme, shared widgets, analyzer-clean build and basic tests.

## Phase 2 - Accounts and sync

- Wire `google-services.json` to the Android build for package `com.diot.mypettitudetracker`.
- Implement `GoogleAuthGateway` with Google Sign-In and Firebase/Supabase auth.
- Store real accounts in `users`; switch accounts by writing `active_account_id`.
- Implement a real `SyncEngine`: upload queue payloads, apply remote changes, resolve conflicts with `updated_at`, and call `markSynced`.
- Add retry/backoff and a visible sync-failure state in Settings.

## Phase 3 - Health reminders

- Implement `ReminderScheduler` with local notifications.
- Schedule doses from `Medication.reminderTimes` and handle timezone changes.
- Add a reminders permission/settings flow under Settings.

## Phase 4 - AI analysis

- Add image picking and local preview.
- Send mood/food images to a cloud endpoint and persist the returned JSON in `analysis_result`.
- Keep the current manual forms as fallback and for offline use.
- Add confidence/risk display and explainability copy.

## Phase 5 - Clinic discovery

- Add a maps/places provider and replace the saved-only clinic list with live search.
- Persist `place_id`, coordinates, ratings and emergency flags in `veterinary_clinics`.
- Add directions and phone actions.

## Phase 6 - Quality and release

- Expand unit tests for repositories with an in-memory Drift executor.
- Add widget tests for Dashboard, pet form and health entry flows.
- Check localization, accessibility labels and small-screen layouts.
- Configure Android signing and iOS distribution, then run a release smoke test.
