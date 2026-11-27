import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/domain/sync_status.dart';
import '../../../core/state/data_changes.dart';
import '../domain/account.dart';
import '../domain/account_repository.dart';

final class AccountRepositoryImpl implements AccountRepository {
  const AccountRepositoryImpl(this._db, this._ref);

  final AppDatabase _db;
  final Ref _ref;

  @override
  Stream<List<Account>> watchAccounts() =>
      _db.select(_db.users).map(_map).watch();

  @override
  Future<Account?> find(String id) async {
    final row = await (_db.select(_db.users)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return row == null ? null : _map(row);
  }

  @override
  Future<void> save(Account account) async {
    await _db.into(_db.users).insert(
          UsersCompanion(
            id: Value(account.id),
            googleId: Value(account.googleId),
            email: Value(account.email),
            displayName: Value(account.displayName),
            avatarUrl: Value(account.avatarUrl),
            createdAt: Value(account.createdAt),
            updatedAt: Value(DateTime.now()),
            syncStatus: Value(account.syncStatus.value),
            deletedAt: Value(account.deletedAt),
          ),
          mode: InsertMode.replace,
        );
    await _db.enqueueSync('users', account.id, jsonEncode(account.toJson()));
    notifyDataChanged(_ref);
  }

  Account _map(UserRow row) => Account(
        id: row.id,
        googleId: row.googleId,
        email: row.email,
        displayName: row.displayName,
        avatarUrl: row.avatarUrl,
        createdAt: row.createdAt,
        updatedAt: row.updatedAt,
        syncStatus: SyncStatus.fromValue(row.syncStatus),
        deletedAt: row.deletedAt,
      );
}
