import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/auth_controller.dart';
import '../../app/data_controllers.dart';
import '../../app/providers.dart';
import '../../data/models/story.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/status_views.dart';

/// Story reader screen: info + content + actions.
class StoryDetailScreen extends ConsumerWidget {
  final String title;

  const StoryDetailScreen({super.key, required this.title});

  Future<void> _toggleFavorite(BuildContext context, WidgetRef ref, Story story) async {
    final username = ref.read(authControllerProvider).user?.username;
    if (username == null) return;
    await ref.read(storyRepositoryProvider).toggleFavorite(story, username);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).favoriteUpdated)),
      );
    }
  }

  Future<void> _share(BuildContext context, Story story) async {
    await SharePlus.instance.share(
      ShareParams(
        subject: story.title,
        text: '${story.title}\n\n${story.content}',
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final stories = ref.watch(storiesProvider).value ?? const <Story>[];
    Story? found;
    for (final s in stories) {
      if (s.title == title) {
        found = s;
        break;
      }
    }
    final story = found;
    if (story == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.appName)),
        body: AppError(message: l10n.storyNotFound),
      );
    }

    final isFavorite = (ref.watch(favoritesProvider).value ?? const <Story>[])
        .any((f) => f.title == story.title);

    return Scaffold(
      appBar: AppBar(
        title: Text(story.title),
        actions: [
          IconButton(
            onPressed: () => _share(context, story),
            icon: const Icon(Icons.share),
            tooltip: l10n.share,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  width: 120,
                  height: 160,
                  child: CachedNetworkImage(
                    imageUrl: story.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey.shade200,
                      child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey.shade300,
                      child: const Icon(Icons.book, size: 40, color: Colors.white),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      story.title,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    if (story.category.isNotEmpty)
                      Chip(label: Text(story.category)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.favorite, size: 18, color: Colors.pink),
                        const SizedBox(width: 4),
                        Text(
                          l10n.favoriteCount(story.favoriteCount),
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat('dd/MM/yyyy').format(
                        DateTime.fromMillisecondsSinceEpoch(story.createdAt),
                      ),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _toggleFavorite(context, ref, story),
                  icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                  label: Text(isFavorite ? l10n.alreadyFavorite : l10n.favorite),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => context.push(
                    '/story/${Uri.encodeComponent(story.title)}/ratings',
                  ),
                  icon: const Icon(Icons.rate_review_outlined),
                  label: Text(l10n.rate),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            l10n.contentLabel,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          SelectableText(
            story.content,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.6),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
