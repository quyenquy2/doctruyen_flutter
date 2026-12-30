import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/data_controllers.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/banner_item.dart';
import '../../l10n/app_localizations.dart';
import '../../shared/widgets/status_views.dart';
import '../../shared/widgets/story_grid.dart';
import 'widgets/banner_carousel.dart';

/// Home screen: banners + categories + new stories.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _selectedCategory = AppConstants.categories.first.viLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final allLabel = AppConstants.categories.first.viLabel;
    final storiesAsync = ref.watch(storiesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appName)),
      body: storiesAsync.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppError(message: '$e', onRetry: () => ref.invalidate(storiesProvider)),
        data: (stories) {
          final banners = ref.watch(bannersProvider).value ?? const <BannerItem>[];
          final storyTitles = stories.map((s) => s.title).toSet();
          // Only show banners that point to existing stories.
          final validBanners = banners
              .where((b) => b.storyTitle.isNotEmpty && storyTitles.contains(b.storyTitle))
              .toList();
          final filtered = _selectedCategory == allLabel
              ? stories
              : stories.where((s) => s.category == _selectedCategory).toList();
          final newest = [...filtered]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
          return ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              BannerCarousel(
                items: validBanners,
                onTap: (banner) =>
                    context.push('/story/${Uri.encodeComponent(banner.storyTitle)}'),
              ),
              const SizedBox(height: 12),
              // _CategoryFilter(
              //   selected: _selectedCategory,
              //   onSelected: (value) => setState(() => _selectedCategory = value),
              // ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
                child: Row(
                  children: [
                    Text(
                      l10n.homeNewStories,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () => context.push('/all'),
                      child: Text(l10n.viewAll),
                    ),
                  ],
                ),
              ),
              if (newest.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: EmptyView(
                    message: l10n.noStoriesInCategory,
                    icon: Icons.menu_book,
                  ),
                )
              else
                StoryGrid(stories: newest.take(8).toList(), shrinkWrap: true),
            ],
          );
        },
      ),
    );
  }
}

/// Horizontal category filter chips.
// class _CategoryFilter extends StatelessWidget {
//   final String selected;
//   final ValueChanged<String> onSelected;
//
//   const _CategoryFilter({required this.selected, required this.onSelected});
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 46,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         itemCount: AppConstants.categories.length,
//         separatorBuilder: (_, _) => const SizedBox(width: 8),
//         itemBuilder: (context, index) {
//           final category = AppConstants.categories[index];
//           return ChoiceChip(
//             avatar: Icon(category.icon, size: 18),
//             label: Text(category.labelFor(context)),
//             selected: category.viLabel == selected,
//             onSelected: (_) => onSelected(category.viLabel),
//           );
//         },
//       ),
//     );
//   }
// }
