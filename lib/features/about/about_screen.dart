import 'package:material_ui/material_ui.dart';

import '../../core/config/app_config.dart';
import '../../l10n/app_localizations.dart';

/// About / app information screen.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Icon(Icons.auto_stories, size: 64, color: Color(0xFF7B4DEE)),
          const SizedBox(height: 12),
          Text(
            l10n.appName,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '${l10n.versionLabel} ${AppConfig.version}',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.menu_book),
                  title: Text(l10n.aboutDescription),
                  subtitle: Text(l10n.aboutDeveloped),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.storage),
                  title: Text(l10n.aboutData),
                  subtitle: Text(l10n.aboutDataValue),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.code),
                  title: Text(l10n.aboutTech),
                  subtitle: Text(l10n.aboutTechValue),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
