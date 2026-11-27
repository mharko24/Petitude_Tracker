import '../../features/accounts/domain/account.dart';

/// Prepared seam for Google Sign-In with multiple accounts on one device.
/// The initial build uses only the local account and never prompts for login.
abstract interface class GoogleAuthGateway {
  Future<Account?> signIn();

  Future<void> signOut(String accountId);

  Stream<List<Account>> watchAccounts();
}

final class OfflineAuthGateway implements GoogleAuthGateway {
  const OfflineAuthGateway(this._accounts);

  final Stream<List<Account>> _accounts;

  @override
  Future<Account?> signIn() async => null;

  @override
  Future<void> signOut(String accountId) async {}

  @override
  Stream<List<Account>> watchAccounts() => _accounts;
}
