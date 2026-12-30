import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/auth_controller.dart';
import '../../app/locale_controller.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/confirm_dialog.dart';

/// Profile screen: user info + feature menu (admins get extra management items).
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await ConfirmDialog.show(
      context,
      title: l10n.logout,
      message: l10n.logoutConfirm,
      confirmText: l10n.logout,
    );
    if (!ok) return;
    await ref.read(authControllerProvider.notifier).signOut();
  }

  Future<void> _showLanguageSheet(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final current = ref.watch(localeControllerProvider).value;
    await showModalBottomSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: RadioGroup<String>(
          groupValue: current?.languageCode ?? 'system',
          onChanged: (value) async {
            if (value == null) return;
            if (value == 'system') {
              await ref.read(localeControllerProvider.notifier).followSystem();
            } else {
              await ref.read(localeControllerProvider.notifier).setLocale(value);
            }
            if (context.mounted) Navigator.of(context).pop();
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  l10n.chooseLanguage,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              RadioListTile<String>(
                value: 'system',
                title: Text(l10n.systemDefault),
              ),
              RadioListTile<String>(
                value: 'vi',
                title: Text(l10n.vietnamese),
              ),
              RadioListTile<String>(
                value: 'en',
                title: Text(l10n.english),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _currentLanguageName(AppLocalizations l10n, String? code) {
    switch (code) {
      case 'vi':
        return l10n.vietnamese;
      case 'en':
        return l10n.english;
      default:
        return l10n.systemDefault;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authControllerProvider).user;
    if (user == null) return const SizedBox.shrink();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    child: Text(
                      user.username.isNotEmpty ? user.username[0].toUpperCase() : '?',
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.username,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(user.email, style: Theme.of(context).textTheme.bodyMedium),
                        const SizedBox(height: 6),
                        _RoleBadge(isAdmin: user.isAdmin, l10n: l10n),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _MenuTile(
            icon: Icons.language,
            title: l10n.language,
            subtitle: _currentLanguageName(l10n, ref.watch(localeControllerProvider).value?.languageCode),
            onTap: () => _showLanguageSheet(context, ref),
          ),
          _MenuTile(
            icon: Icons.edit_outlined,
            title: l10n.updateInfo,
            onTap: () => context.push('/account/update'),
          ),
          _MenuTile(
            icon: Icons.lock_outline,
            title: l10n.changePassword,
            onTap: () => context.push('/account/password'),
          ),
          if (user.isAdmin) ...[
            _MenuTile(
              icon: Icons.menu_book,
              title: l10n.manageStories,
              onTap: () => context.push('/admin/stories'),
            ),
            _MenuTile(
              icon: Icons.group_outlined,
              title: l10n.manageAccounts,
              onTap: () => context.push('/admin/accounts'),
            ),
          ],
          _MenuTile(
            icon: Icons.info_outline,
            title: l10n.about,
            onTap: () => context.push('/about'),
          ),
          _MenuTile(
            icon: Icons.logout,
            title: l10n.logout,
            danger: true,
            onTap: () => _logout(context, ref),
          ),
        ],
      ),
    );
  }
}

class _RoleBadge extends StatelessWidget {
  final bool isAdmin;
  final AppLocalizations l10n;

  const _RoleBadge({required this.isAdmin, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final color = isAdmin ? const Color(0xFF7B4DEE) : Colors.teal;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isAdmin ? l10n.roleAdmin : l10n.roleUser,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final bool danger;

  const _MenuTile({
    required this.icon,
    required this.title,
    this.subtitle,
    required this.onTap,
    this.danger = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = danger ? Theme.of(context).colorScheme.error : null;
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: TextStyle(color: color)),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
