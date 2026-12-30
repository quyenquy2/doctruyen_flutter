import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/models/banner_item.dart';
import '../data/models/rating.dart';
import '../data/models/account.dart';
import '../data/models/story.dart';
import 'auth_controller.dart';
import 'providers.dart';

/// List of ad banners.
class BannersNotifier extends AsyncNotifier<List<BannerItem>> {
  @override
  Future<List<BannerItem>> build() async {
    final repo = ref.watch(storyRepositoryProvider);
    final sub = repo.watchBanners().listen((banners) {
      if (ref.mounted) state = AsyncData(banners);
    });
    ref.onDispose(sub.cancel);
    return repo.getBanners();
  }
}

final bannersProvider = AsyncNotifierProvider<BannersNotifier, List<BannerItem>>(BannersNotifier.new);

/// List of stories (realtime).
class StoriesNotifier extends AsyncNotifier<List<Story>> {
  @override
  Future<List<Story>> build() async {
    final repo = ref.watch(storyRepositoryProvider);
    final sub = repo.watchStories().listen((stories) {
      if (ref.mounted) state = AsyncData(stories);
    });
    ref.onDispose(sub.cancel);
    return repo.getStories();
  }
}

final storiesProvider = AsyncNotifierProvider<StoriesNotifier, List<Story>>(StoriesNotifier.new);

/// Favorite stories of the current user.
class FavoritesNotifier extends AsyncNotifier<List<Story>> {
  @override
  Future<List<Story>> build() async {
    final repo = ref.watch(storyRepositoryProvider);
    final username = ref.watch(authControllerProvider).user?.username;
    if (username == null) return const [];
    final sub = repo.watchFavorites(username).listen((stories) {
      if (ref.mounted) state = AsyncData(stories);
    });
    ref.onDispose(sub.cancel);
    return repo.getFavorites(username);
  }
}

final favoritesProvider =
    AsyncNotifierProvider<FavoritesNotifier, List<Story>>(FavoritesNotifier.new);

/// Ratings of a single story.
class RatingsNotifier extends AsyncNotifier<List<Rating>> {
  final String title;

  RatingsNotifier(this.title);

  @override
  Future<List<Rating>> build() async {
    final repo = ref.watch(storyRepositoryProvider);
    final sub = repo.watchRatings(title).listen((ratings) {
      if (ref.mounted) state = AsyncData(ratings);
    });
    ref.onDispose(sub.cancel);
    return repo.getRatings(title);
  }
}

final ratingsProvider =
    AsyncNotifierProvider.family<RatingsNotifier, List<Rating>, String>(
  (arg) => RatingsNotifier(arg),
);

/// List of accounts (admin only).
class UsersNotifier extends AsyncNotifier<List<Account>> {
  @override
  Future<List<Account>> build() async {
    final repo = ref.watch(storyRepositoryProvider);
    final sub = repo.watchUsers().listen((users) {
      if (ref.mounted) state = AsyncData(users);
    });
    ref.onDispose(sub.cancel);
    return repo.getUsers();
  }
}

final usersProvider = AsyncNotifierProvider<UsersNotifier, List<Account>>(UsersNotifier.new);
