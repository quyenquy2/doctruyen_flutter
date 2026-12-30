import '../../data/models/account.dart';

/// Business interface for user authentication.
abstract class AuthRepository {
    /// Stream of the current sign-in state (emits the current value immediately).
  Stream<Account?> authStateChanges();

  Future<Account> login({required String email, required String password});

  Future<void> register(Account account);

    /// Sends a password reset link to the given email.
  Future<void> resetPassword(String email);

  Future<void> updateProfile(Account account, {String? currentPassword});

  Future<void> changePassword({required String currentPassword, required String newPassword});

  Future<void> signOut();
}
