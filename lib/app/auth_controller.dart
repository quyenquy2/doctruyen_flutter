import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/account.dart';
import 'providers.dart';

/// Sign-in session state of the app.
class AuthState {
  final Account? user;

  const AuthState({this.user});

  bool get isLoggedIn => user != null;
  bool get isAdmin => user?.isAdmin ?? false;
}

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    final repo = ref.watch(authRepositoryProvider);
    final sub = repo.authStateChanges().listen((user) {
      if (ref.mounted) state = AuthState(user: user);
    });
    ref.onDispose(sub.cancel);
    return const AuthState();
  }

  Future<void> login({required String email, required String password}) async {
    final repo = ref.read(authRepositoryProvider);
    final user = await repo.login(email: email, password: password);
    if (ref.mounted) state = AuthState(user: user);
  }

  Future<void> register({
    required String username,
    required String email,
    required String password,
  }) async {
    final repo = ref.read(authRepositoryProvider);
    await repo.register(
      Account(username: username, password: password, email: email, role: 0),
    );
  }

  Future<void> updateProfile(Account account, {String? currentPassword}) async {
    final repo = ref.read(authRepositoryProvider);
    await repo.updateProfile(account, currentPassword: currentPassword);
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final repo = ref.read(authRepositoryProvider);
    await repo.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
  }

  Future<void> signOut() async {
    final repo = ref.read(authRepositoryProvider);
    await repo.signOut();
    if (ref.mounted) state = const AuthState();
  }
}

final authControllerProvider = NotifierProvider<AuthController, AuthState>(AuthController.new);
