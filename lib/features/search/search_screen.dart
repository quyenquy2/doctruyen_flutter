import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/data_controllers.dart';
import '../../data/models/story.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/status_views.dart';
import '../../shared/widgets/story_grid.dart';

/// Screen to search stories by title.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  String _keyword = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final stories = ref.watch(storiesProvider).value ?? const <Story>[];
    final keyword = _keyword.trim().toLowerCase();
    final results = keyword.isEmpty
        ? const <Story>[]
        : stories.where((s) => s.title.toLowerCase().contains(keyword)).toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.searchTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              onChanged: (value) => setState(() => _keyword = value),
              decoration: InputDecoration(
                hintText: l10n.searchHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _keyword.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _controller.clear();
                          setState(() => _keyword = '');
                        },
                        icon: const Icon(Icons.clear),
                      ),
              ),
            ),
          ),
          Expanded(
            child: keyword.isEmpty
                ? EmptyView(message: l10n.searchEmpty, icon: Icons.search)
                : results.isEmpty
                    ? EmptyView(message: l10n.searchNoResults, icon: Icons.search_off)
                    : StoryGrid(stories: results),
          ),
        ],
      ),
    );
  }
}
