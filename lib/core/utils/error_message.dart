import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuthException;

import '../../l10n/app_localizations.dart';
import 'app_exception.dart';

/// Maps an error (AppException or FirebaseAuthException) to a localized,
/// user-friendly message. Falls back to the raw error text.
String localizedErrorMessage(AppLocalizations l10n, Object error) {
  if (error is AppException) {
    switch (error.code) {
      case 'invalidCredentials':
        return l10n.errorInvalidCredentials;
      case 'usernameTaken':
        return l10n.errorUsernameTaken;
      case 'emailInUse':
        return l10n.errorEmailInUse;
      case 'emailNotFound':
        return l10n.errorEmailNotFound;
      case 'accountNotFound':
        return l10n.errorAccountNotFound;
      case 'wrongCurrentPassword':
        return l10n.errorWrongCurrentPassword;
      case 'notLoggedIn':
        return l10n.errorNotLoggedIn;
      case 'storyTitleTaken':
        return l10n.errorStoryTitleTaken;
      case 'accountInfoNotFound':
        return l10n.errorAccountInfoNotFound;
      default:
        return l10n.errorGeneric;
    }
  }
  if (error is FirebaseAuthException) {
    switch (error.code) {
      case 'email-already-in-use':
        return l10n.errorEmailInUse;
      case 'weak-password':
        return l10n.errorWeakPassword;
      case 'operation-not-allowed':
        return l10n.errorOperationNotAllowed;
      case 'invalid-credential':
      case 'wrong-password':
      case 'invalid-email':
        return l10n.errorInvalidCredentials;
      case 'user-not-found':
        return l10n.errorEmailNotFound;
      case 'user-disabled':
        return l10n.errorUserDisabled;
      case 'too-many-requests':
        return l10n.errorTooManyRequests;
      case 'network-request-failed':
        return l10n.errorNetwork;
      default:
        return error.message ?? l10n.errorGeneric;
    }
  }
  return '$error';
}
