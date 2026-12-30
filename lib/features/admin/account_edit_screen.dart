import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/data_controllers.dart';
import '../../app/providers.dart';
import '../../core/utils/validators.dart';
import '../../data/models/account.dart';
import '../../l10n/app_localizations.dart';
import '../../core/utils/error_message.dart';

/// Add / edit account screen (Admin).
///
/// - `username == null`: create a new account.
/// - `username != null`: edit the account named `username`.
class AccountEditScreen extends ConsumerStatefulWidget {
  final String? username;

  const AccountEditScreen({super.key, this.username});

  @override
  ConsumerState<AccountEditScreen> createState() => _AccountEditScreenState();
}

class _AccountEditScreenState extends ConsumerState<AccountEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isAdmin = false;
  bool _submitting = false;

  bool get _isEdit => widget.username != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      final users = ref.read(usersProvider).value ?? const <Account>[];
      Account? account;
      for (final u in users) {
        if (u.username == widget.username) {
          account = u;
          break;
        }
      }
      if (account != null) {
        _usernameController.text = account.username;
        _emailController.text = account.email;
        _isAdmin = account.isAdmin;
      }
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(storyRepositoryProvider);
    setState(() => _submitting = true);
    try {
      if (_isEdit) {
        final users = ref.read(usersProvider).value ?? const <Account>[];
        Account? existing;
        for (final u in users) {
          if (u.username == widget.username) {
            existing = u;
            break;
          }
        }
        if (existing == null) throw l10n.validRequired;
        await repo.updateUser(existing.copyWith(
          email: _emailController.text.trim(),
          role: _isAdmin ? 1 : 0,
          password: _passwordController.text.isEmpty ? existing.password : _passwordController.text,
        ));
      } else {
        await repo.addUser(Account(
          username: _usernameController.text.trim(),
          password: _passwordController.text,
          email: _emailController.text.trim(),
          role: _isAdmin ? 1 : 0,
        ));
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.accountSaved)),
        );
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(localizedErrorMessage(AppLocalizations.of(context), e))));
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? l10n.editAccountTitle : l10n.addAccountTitle)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _usernameController,
              enabled: !_isEdit,
              decoration: InputDecoration(
                labelText: l10n.accountName,
                prefixIcon: const Icon(Icons.person_outline),
              ),
              validator: (v) => Validators.required(l10n, v),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: l10n.email,
                prefixIcon: const Icon(Icons.email_outlined),
              ),
              validator: (v) => Validators.email(l10n, v),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: _isEdit ? l10n.newPasswordOptional : l10n.password,
                prefixIcon: const Icon(Icons.lock_outline),
              ),
              validator: (v) {
                if (!_isEdit) return Validators.password(l10n, v);
                if (v != null && v.isNotEmpty && v.length < 6) return l10n.validPasswordMin;
                return null;
              },
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.adminAccount),
              subtitle: Text(l10n.adminAccountDesc),
              value: _isAdmin,
              onChanged: (value) => setState(() => _isAdmin = value),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _submitting ? null : _save,
              child: _submitting
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.saveAccount),
            ),
          ],
        ),
      ),
    );
  }
}
