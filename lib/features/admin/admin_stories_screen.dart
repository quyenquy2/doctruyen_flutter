import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/data_controllers.dart';
import '../../app/providers.dart';
import '../../data/models/story.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/confirm_dialog.dart';
import '../../shared/widgets/status_views.dart';

/// Story management screen (Admin): view, edit, delete, add.
class AdminStoriesScreen extends ConsumerWidget {
  const AdminStoriesScreen({super.key});

  Future<void> _delete(BuildContext context, WidgetRef ref, Story story) async {
    final l10n = AppLocalizations.of(context);
    final ok = await ConfirmDialog.show(
      context,
      title: l10n.deleteStory,
      message: l10n.deleteStoryConfirm(story.title),
      confirmText: l10n.delete,
    );
    if (!ok) return;
    await ref.read(storyRepositoryProvider).deleteStory(story);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final storiesAsync = ref.watch(storiesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminStoriesTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/admin/stories/edit'),
        icon: const Icon(Icons.add),
        label: Text(l10n.addStory),
      ),
      body: storiesAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppError(message: '$e', onRetry: () => ref.invalidate(storiesProvider)),
        data: (stories) => ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          itemCount: stories.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final story = stories[index];
            return Card(
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    width: 48,
                    height: 64,
                    child: CachedNetworkImage(
                      imageUrl: story.imageUrl,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.book, color: Colors.white),
                      ),
                    ),
                  ),
                ),
                title: Text(story.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                subtitle: Text(
                  '${story.category.isEmpty ? l10n.uncategorized : story.category} • '
                  '${l10n.favoriteCount(story.favoriteCount)}',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () => context.push(
                        '/admin/stories/edit?title=${Uri.encodeQueryComponent(story.title)}',
                      ),
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: l10n.editStoryTitle,
                    ),
                    IconButton(
                      onPressed: () => _delete(context, ref, story),
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      tooltip: l10n.deleteStory,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
