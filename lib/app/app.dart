import '../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/config/app_config.dart';
import '../core/theme/app_theme.dart';
import 'app_router.dart';
import 'auth_controller.dart';
import 'locale_controller.dart';

/// Root widget of the app.
class DoctruyenApp extends ConsumerWidget {
  const DoctruyenApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keeps the auth session alive so the router can follow it.
    ref.watch(authControllerProvider);
    final router = ref.watch(routerProvider);
    final locale = ref.watch(localeControllerProvider).value;

    return MaterialApp.router(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
    );
  }
}
