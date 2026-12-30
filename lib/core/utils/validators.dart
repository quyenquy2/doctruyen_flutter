import '../../l10n/app_localizations.dart';

/// Form input validation helpers (messages are localized).
class Validators {
  const Validators._();

  static String? required(AppLocalizations l10n, String? value) {
    if (value == null || value.trim().isEmpty) return l10n.validRequired;
    return null;
  }

  static String? email(AppLocalizations l10n, String? value) {
    if (value == null || value.trim().isEmpty) return l10n.validEmail;
    final pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return pattern.hasMatch(value.trim()) ? null : l10n.validEmailInvalid;
  }

  static String? password(AppLocalizations l10n, String? value) {
    if (value == null || value.isEmpty) return l10n.validPassword;
    if (value.length < 6) return l10n.validPasswordMin;
    return null;
  }

  static String? confirmPassword(AppLocalizations l10n, String? value, String password) {
    if (value == null || value.isEmpty) return l10n.validConfirm;
    if (value != password) return l10n.validConfirmMismatch;
    return null;
  }
}
