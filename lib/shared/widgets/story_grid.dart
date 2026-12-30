import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/story.dart';
import 'story_card.dart';

/// Grid that displays a list of stories.
///
/// - `shrinkWrap = true`: use when placed inside a ListView/CustomScrollView.
/// - `shrinkWrap = false`: scrolls independently.
class StoryGrid extends StatelessWidget {
  final List<Story> stories;
  final bool shrinkWrap;

  const StoryGrid({super.key, required this.stories, this.shrinkWrap = false});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: shrinkWrap,
      physics: shrinkWrap ? const NeverScrollableScrollPhysics() : null,
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.56,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: stories.length,
      itemBuilder: (context, index) {
        final story = stories[index];
        return StoryCard(
          story: story,
          onTap: () => context.push('/story/${Uri.encodeComponent(story.title)}'),
        );
      },
    );
  }
}
