abstract interface class ReminderScheduler {
  Future<void> schedule({
    required String id,
    required String title,
    required String body,
    required DateTime dueAt,
  });

  Future<void> cancel(String id);
}

/// Offline-first placeholder: reminders are stored and surfaced by the app but
/// no OS notification plugin is wired until the notifications milestone.
final class NoOpReminderScheduler implements ReminderScheduler {
  const NoOpReminderScheduler();

  @override
  Future<void> schedule({
    required String id,
    required String title,
    required String body,
    required DateTime dueAt,
  }) async {}

  @override
  Future<void> cancel(String id) async {}
}
