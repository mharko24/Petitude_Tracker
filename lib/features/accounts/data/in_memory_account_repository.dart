import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/state/data_changes.dart';
import '../domain/account.dart';
import '../domain/account_repository.dart';

final class InMemoryAccountRepository implements AccountRepository {
  const InMemoryAccountRepository(this._ref, this._accounts);

  final Ref _ref;
  final List<Account> _accounts;

  @override
  Stream<List<Account>> watchAccounts() async* {
    yield List.unmodifiable(_accounts);
  }

  @override
  Future<Account?> find(String id) async =>
      _accounts.where((account) => account.id == id).firstOrNull;

  @override
  Future<void> save(Account account) async {
    _accounts.removeWhere((item) => item.id == account.id);
    _accounts.add(account);
    notifyDataChanged(_ref);
  }
}
