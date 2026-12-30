import 'package:material_ui/material_ui.dart';

/// Story category shown on the home screen.
///
/// `viLabel` is also the stable filter value stored in story data,
/// so filtering keeps working regardless of the app locale.
class Category {
  final String viLabel;
  final String enLabel;
  final IconData icon;

  const Category(this.viLabel, this.enLabel, this.icon);

  String labelFor(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'vi' ? viLabel : enLabel;
}

/// Constants shared across the app.
class AppConstants {
  const AppConstants._();

  /// Default cover image used when no image URL is provided.
  static const String defaultCover = 'https://picsum.photos/seed/doctruyen/400/600';

  /// Category list (the first item "Tất cả" is the default filter).
  static const List<Category> categories = [
    Category('Tất cả', 'All', Icons.apps),
    Category('Truyện tranh', 'Comics', Icons.auto_stories),
    Category('Tiểu thuyết', 'Novel', Icons.menu_book),
    Category('Ngôn tình', 'Romance', Icons.favorite),
    Category('Kiếm hiệp', 'Wuxia', Icons.sports_martial_arts),
    Category('Kinh dị', 'Horror', Icons.nightlight),
    Category('Cổ tích', 'Fairy tale', Icons.auto_awesome),
    Category('Truyện cười', 'Humor', Icons.sentiment_very_satisfied),
  ];

  static const Color primaryColor = Color(0xFF7B4DEE);
}
