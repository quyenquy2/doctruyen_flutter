import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/auth_controller.dart';
import '../../app/data_controllers.dart';
import '../../app/providers.dart';
import '../../data/models/account.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/confirm_dialog.dart';
import '../../shared/widgets/status_views.dart';

/// Account management screen (Admin): view, edit, delete, add.
class AdminAccountsScreen extends ConsumerWidget {
  const AdminAccountsScreen({super.key});

  Future<void> _delete(BuildContext context, WidgetRef ref, Account account) async {
    final l10n = AppLocalizations.of(context);
    final currentUser = ref.read(authControllerProvider).user;
    if (currentUser?.username == account.username) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.cannotDeleteSelf)),
        );
      }
      return;
    }
    final ok = await ConfirmDialog.show(
      context,
      title: l10n.deleteAccount,
      message: l10n.deleteAccountConfirm(account.username),
      confirmText: l10n.delete,
    );
    if (!ok) return;
    await ref.read(storyRepositoryProvider).deleteUser(account);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final usersAsync = ref.watch(usersProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminAccountsTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/admin/accounts/edit'),
        icon: const Icon(Icons.add),
        label: Text(l10n.addAccount),
      ),
      body: usersAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppError(message: '$e', onRetry: () => ref.invalidate(usersProvider)),
        data: (users) => ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          itemCount: users.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final account = users[index];
            return Card(
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(
                    account.username.isNotEmpty ? account.username[0].toUpperCase() : '?',
                  ),
                ),
                title: Text(account.username),
                subtitle: Text(account.email),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (account.isAdmin)
                      Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF7B4DEE).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          l10n.roleAdmin,
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                        ),
                      ),
                    IconButton(
                      onPressed: () => context.push(
                        '/admin/accounts/edit?username=${Uri.encodeQueryComponent(account.username)}',
                      ),
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: l10n.editAccountTitle,
                    ),
                    IconButton(
                      onPressed: () => _delete(context, ref, account),
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      tooltip: l10n.deleteAccount,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
