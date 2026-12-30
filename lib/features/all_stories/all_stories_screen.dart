import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/data_controllers.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/status_views.dart';
import '../../shared/widgets/story_grid.dart';

/// Screen listing all stories.
class AllStoriesScreen extends ConsumerWidget {
  const AllStoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final storiesAsync = ref.watch(storiesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.allStoriesTitle)),
      body: storiesAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppError(message: '$e', onRetry: () => ref.invalidate(storiesProvider)),
        data: (stories) => StoryGrid(stories: stories),
      ),
    );
  }
}
