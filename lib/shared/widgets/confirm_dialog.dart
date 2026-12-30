import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// Shared confirmation dialog. Returns `true` when the user accepts.
class ConfirmDialog {
  const ConfirmDialog._();

  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
  }) async {
    final l10n = AppLocalizations.of(context);
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(confirmText == 'Confirm' ? l10n.confirm : confirmText),
          ),
        ],
      ),
    );
    return result ?? false;
  }
}
