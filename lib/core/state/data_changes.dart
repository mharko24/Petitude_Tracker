import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Lets any repository invalidate derived providers (dashboard, sync badge)
/// after a local write without coupling data code to the UI.
final dataRevisionProvider = StateProvider<int>((ref) => 0);

void notifyDataChanged(Ref ref) =>
    ref.read(dataRevisionProvider.notifier).update((count) => count + 1);
