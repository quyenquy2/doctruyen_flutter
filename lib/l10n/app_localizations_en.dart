// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Story Reader';

  @override
  String get login => 'Log in';

  @override
  String get loginSubtitle => 'Log in to continue';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get register => 'Register';

  @override
  String get backToLogin => 'Back to login';

  @override
  String get registerTitle => 'Create account';

  @override
  String get registerSubtitle => 'Join the reading community';

  @override
  String get username => 'Username';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get registerSuccess => 'Registration successful, please log in';

  @override
  String get forgotTitle => 'Forgot password';

  @override
  String get forgotSubtitle =>
      'We\'ll send a password reset link to your email';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get resetLinkSent =>
      'A password reset link has been sent to your email';

  @override
  String get validRequired => 'Please fill in this field';

  @override
  String get validEmail => 'Please enter your email';

  @override
  String get validEmailInvalid => 'Invalid email address';

  @override
  String get validPassword => 'Please enter your password';

  @override
  String get validPasswordMin => 'Password must be at least 6 characters';

  @override
  String get validConfirm => 'Please re-enter your password';

  @override
  String get validConfirmMismatch => 'Passwords do not match';

  @override
  String get homeNewStories => 'New stories';

  @override
  String get homeTab => 'Home';

  @override
  String get viewAll => 'View all';

  @override
  String get noStoriesInCategory => 'No stories in this category yet';

  @override
  String get storyNotFound => 'Story not found';

  @override
  String favoriteCount(Object count) {
    return '$count favorites';
  }

  @override
  String get contentLabel => 'Content';

  @override
  String get alreadyFavorite => 'Favorited';

  @override
  String get favorite => 'Favorite';

  @override
  String get rate => 'Rate';

  @override
  String get share => 'Share';

  @override
  String get favoriteUpdated => 'Favorites updated';

  @override
  String get ratingsTitle => 'Ratings';

  @override
  String get noRatings => 'No ratings yet';

  @override
  String get writeRating => 'Write a rating';

  @override
  String get ratingHint => 'Enter your rating...';

  @override
  String get send => 'Send';

  @override
  String get ratingSent => 'Rating submitted';

  @override
  String get searchTitle => 'Search';

  @override
  String get searchHint => 'Enter a story title...';

  @override
  String get searchEmpty => 'Type a story title to search';

  @override
  String get searchNoResults => 'No stories found';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesEmpty => 'No favorite stories yet';

  @override
  String get allStoriesTitle => 'All stories';

  @override
  String get profileTitle => 'Profile';

  @override
  String get updateInfo => 'Update information';

  @override
  String get changePassword => 'Change password';

  @override
  String get manageStories => 'Manage stories';

  @override
  String get manageAccounts => 'Manage accounts';

  @override
  String get about => 'About';

  @override
  String get logout => 'Log out';

  @override
  String get logoutConfirm => 'Are you sure you want to log out?';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleUser => 'User';

  @override
  String get language => 'Language';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get systemDefault => 'System default';

  @override
  String get vietnamese => 'Tiếng Việt';

  @override
  String get english => 'English';

  @override
  String get updateInfoTitle => 'Update information';

  @override
  String get currentPassword => 'Current password';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get updateSuccess => 'Updated successfully';

  @override
  String get changePasswordTitle => 'Change password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get changePasswordSuccess => 'Password changed successfully';

  @override
  String get adminStoriesTitle => 'Manage stories';

  @override
  String get addStory => 'Add story';

  @override
  String get deleteStory => 'Delete story';

  @override
  String deleteStoryConfirm(Object title) {
    return 'Delete \"$title\"? All related favorites and ratings will also be deleted.';
  }

  @override
  String get delete => 'Delete';

  @override
  String get uncategorized => 'Uncategorized';

  @override
  String get addStoryTitle => 'Add story';

  @override
  String get editStoryTitle => 'Edit story';

  @override
  String get storyTitleField => 'Story title';

  @override
  String get categoryField => 'Category';

  @override
  String get storyTitleRequired => 'Please enter the story title';

  @override
  String get categoryRequired => 'Please choose a category';

  @override
  String get imageUrlLabel => 'Cover image link';

  @override
  String get storyContent => 'Content';

  @override
  String get contentRequired => 'Please enter the story content';

  @override
  String get saveStory => 'Save story';

  @override
  String get storySaved => 'Story saved';

  @override
  String get imageHint =>
      'Tip: put the image in hosting/covers/ then deploy, paste the URL https://doctruyenflutter.web.app/covers/<file>. See README.';

  @override
  String get adminAccountsTitle => 'Manage accounts';

  @override
  String get addAccount => 'Add account';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String deleteAccountConfirm(Object username) {
    return 'Delete account \"$username\"?';
  }

  @override
  String get cannotDeleteSelf =>
      'You cannot delete the account you are logged in with';

  @override
  String get addAccountTitle => 'Add account';

  @override
  String get editAccountTitle => 'Edit account';

  @override
  String get accountName => 'Username';

  @override
  String get newPasswordOptional =>
      'New password (leave empty to keep current)';

  @override
  String get adminAccount => 'Admin account';

  @override
  String get adminAccountDesc => 'Can manage stories and accounts';

  @override
  String get saveAccount => 'Save account';

  @override
  String get accountSaved => 'Account saved';

  @override
  String get aboutTitle => 'About';

  @override
  String get versionLabel => 'Version';

  @override
  String get aboutDescription => 'Online story reading app';

  @override
  String get aboutDeveloped => 'Developed with Flutter';

  @override
  String get aboutData => 'Data';

  @override
  String get aboutDataValue => 'Firebase Realtime Database or Demo mode';

  @override
  String get aboutTech => 'Tech';

  @override
  String get aboutTechValue =>
      'Flutter • Riverpod • go_router • Clean Architecture';

  @override
  String get retry => 'Retry';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get errorInvalidCredentials => 'Email or password is incorrect';

  @override
  String get errorUsernameTaken => 'Username already exists';

  @override
  String get errorEmailInUse => 'Email is already in use';

  @override
  String get errorEmailNotFound => 'No account found with this email';

  @override
  String get errorAccountNotFound => 'Account not found';

  @override
  String get errorWrongCurrentPassword => 'Current password is incorrect';

  @override
  String get errorNotLoggedIn => 'You are not logged in';

  @override
  String get errorStoryTitleTaken => 'Story title already exists';

  @override
  String get errorAccountInfoNotFound => 'Account information not found';

  @override
  String get errorWeakPassword => 'Password is too weak';

  @override
  String get errorOperationNotAllowed => 'This operation is not allowed';

  @override
  String get errorUserDisabled => 'This account has been disabled';

  @override
  String get errorTooManyRequests =>
      'Too many requests, please try again later';

  @override
  String get errorNetwork => 'Network error, please check your connection';

  @override
  String get errorGeneric => 'Something went wrong, please try again';
}
