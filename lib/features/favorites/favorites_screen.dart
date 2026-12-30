import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/data_controllers.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/status_views.dart';
import '../../shared/widgets/story_grid.dart';

/// Screen listing the user's favorite stories.
class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final favoritesAsync = ref.watch(favoritesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.favoritesTitle)),
      body: favoritesAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppError(
          message: '$e',
          onRetry: () => ref.invalidate(favoritesProvider),
        ),
        data: (stories) => stories.isEmpty
            ? EmptyView(message: l10n.favoritesEmpty, icon: Icons.favorite_border)
            : StoryGrid(stories: stories),
      ),
    );
  }
}
