import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/config/app_config.dart';
import '../core/theme/app_theme.dart';
import '../l10n/app_localizations.dart';
import 'app_router.dart';
import 'auth_controller.dart';
import 'locale_controller.dart';

/// Root widget of the app.
///
/// On the web the app is centered in a phone-like portrait frame so it
/// looks right on wide desktop screens. Native platforms are unaffected.
class DoctruyenApp extends ConsumerWidget {
  const DoctruyenApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keeps the auth session alive so the router can follow it.
    ref.watch(authControllerProvider);
    final router = ref.watch(routerProvider);
    final locale = ref.watch(localeControllerProvider).value;

    final app = MaterialApp.router(
      title: AppConfig.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
    );

    if (!kIsWeb) return app;

    // Web only: constrain to a portrait phone-like frame, centered on screen.
    return ColoredBox(
      color: const Color(0xFF14161A),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF2A2E35), width: 2),
              ),
              child: ClipRect(child: app),
            ),
          ),
        ),
      ),
    );
  }
}
