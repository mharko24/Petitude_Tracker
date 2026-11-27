import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

import 'app.dart';
import 'core/database/app_database.dart';
import 'core/di/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();

  final database = await AppDatabase.open();
  await database.ensureDefaultAccount();
  final activeAccountId = await database.readActiveAccountId();

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
        activeAccountIdProvider.overrideWith((ref) => activeAccountId),
      ],
      child: const PettitudeApp(),
    ),
  );
}
