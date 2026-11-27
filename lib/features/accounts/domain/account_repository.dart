import '../domain/account.dart';

abstract interface class AccountRepository {
  Stream<List<Account>> watchAccounts();

  Future<Account?> find(String id);

  Future<void> save(Account account);
}
