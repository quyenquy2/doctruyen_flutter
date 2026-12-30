import '../../data/models/banner_item.dart';
import '../../data/models/rating.dart';
import '../../data/models/account.dart';
import '../../data/models/story.dart';

/// Business interface for story data.
abstract class StoryRepository {
    // Banners
  Stream<List<BannerItem>> watchBanners();
  Future<List<BannerItem>> getBanners();

    // Stories
  Stream<List<Story>> watchStories();
  Future<List<Story>> getStories();
  Future<List<Story>> searchStories(String keyword);
  Future<void> addStory(Story story);
  Future<void> updateStory(Story story, {String? oldTitle});
  Future<void> deleteStory(Story story);

    // Favorites
  Stream<List<Story>> watchFavorites(String username);
  Future<List<Story>> getFavorites(String username);
  Future<void> toggleFavorite(Story story, String username);

    // Ratings
  Stream<List<Rating>> watchRatings(String title);
  Future<List<Rating>> getRatings(String title);
  Future<void> addRating(Rating rating);

    // Accounts (admin)
  Stream<List<Account>> watchUsers();
  Future<List<Account>> getUsers();
  Future<void> addUser(Account account);
  Future<void> updateUser(Account account);
  Future<void> deleteUser(Account account);
}
