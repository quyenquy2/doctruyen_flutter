import 'dart:async';

import '../../core/utils/app_exception.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/story_repository.dart';
import '../datasources/demo/demo_data.dart';
import '../models/banner_item.dart';
import '../models/rating.dart';
import '../models/account.dart';
import '../models/story.dart';
import '../models/favorite.dart';

/// Repository backed by in-memory demo data.
///
/// Used when Firebase is not configured yet (`AppConfig.useFirebase == false`).
class DemoRepository implements AuthRepository, StoryRepository {
  final List<Account> _accounts = List.of(DemoData.accounts);
  final List<Story> _stories = List.of(DemoData.stories);
  final List<Favorite> _favorites = <Favorite>[];
  final List<Rating> _ratings = List.of(DemoData.ratings);

  Account? _currentUser;

  final _authCtrl = StreamController<Account?>.broadcast();
  final _storiesCtrl = StreamController<void>.broadcast();
  final _favoritesCtrl = StreamController<void>.broadcast();
  final _ratingsCtrl = StreamController<void>.broadcast();
  final _usersCtrl = StreamController<void>.broadcast();

  // ---------- Helpers ----------

  Story? _findStory(String title) {
    for (final s in _stories) {
      if (s.title == title) return s;
    }
    return null;
  }

  Account? _findAccountByUsername(String username) {
    for (final a in _accounts) {
      if (a.username == username) return a;
    }
    return null;
  }

  Account? _findAccountByEmail(String email) {
    for (final a in _accounts) {
      if (a.email == email) return a;
    }
    return null;
  }

  static int _dec(int value) => value <= 0 ? 0 : value - 1;

  void _emitAll() {
    _storiesCtrl.add(null);
    _favoritesCtrl.add(null);
    _ratingsCtrl.add(null);
    _usersCtrl.add(null);
  }

  // ---------- Auth ----------

  @override
  Stream<Account?> authStateChanges() async* {
    yield _currentUser;
    yield* _authCtrl.stream;
  }

  @override
  Future<Account> login({required String email, required String password}) async {
    final account = _findAccountByEmail(email.trim());
    if (account == null || account.password != password) {
      throw const AppException('invalidCredentials');
    }
    _currentUser = account;
    _authCtrl.add(account);
    return account;
  }

  @override
  Future<void> register(Account account) async {
    if (_findAccountByUsername(account.username) != null) {
      throw const AppException('usernameTaken');
    }
    if (_findAccountByEmail(account.email) != null) {
      throw const AppException('emailInUse');
    }
    _accounts.add(account);
    _usersCtrl.add(null);
  }

  @override
  Future<void> resetPassword(String email) async {
    if (_findAccountByEmail(email.trim()) == null) {
      throw const AppException('emailNotFound');
    }
        // Demo mode does not send real emails.
  }

  @override
  Future<void> updateProfile(Account account, {String? currentPassword}) async {
    final index = _accounts.indexWhere((a) => a.username == account.username);
    if (index < 0) throw const AppException('accountNotFound');
    final old = _accounts[index];
    if (currentPassword != null && old.password != currentPassword) {
      throw const AppException('wrongCurrentPassword');
    }
    final emailOwner = _findAccountByEmail(account.email);
    if (emailOwner != null && emailOwner.username != account.username) {
      throw const AppException('emailInUse');
    }
    final updated = old.copyWith(email: account.email, password: account.password);
    _accounts[index] = updated;
    if (_currentUser?.username == updated.username) {
      _currentUser = updated;
      _authCtrl.add(updated);
    }
    _usersCtrl.add(null);
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final current = _currentUser;
    if (current == null) throw const AppException('notLoggedIn');
    if (current.password != currentPassword) {
      throw const AppException('wrongCurrentPassword');
    }
    final index = _accounts.indexWhere((a) => a.username == current.username);
    final updated = current.copyWith(password: newPassword);
    _accounts[index] = updated;
    _currentUser = updated;
    _authCtrl.add(updated);
  }

  @override
  Future<void> signOut() async {
    _currentUser = null;
    _authCtrl.add(null);
  }

  // ---------- Banner ----------

  List<BannerItem> get _defaultBanners {
        // Default: first 4 stories are used as banners.
    return _stories.take(4).map((s) => BannerItem(imageUrl: s.imageUrl, storyTitle: s.title)).toList();
  }

  @override
  Stream<List<BannerItem>> watchBanners() async* {
    yield _defaultBanners;
  }

  @override
  Future<List<BannerItem>> getBanners() async => _defaultBanners;

    // ---------- Stories ----------

  @override
  Stream<List<Story>> watchStories() async* {
    yield List.unmodifiable(_stories);
    yield* _storiesCtrl.stream.map((_) => List.unmodifiable(_stories));
  }

  @override
  Future<List<Story>> getStories() async => List.unmodifiable(_stories);

  @override
  Future<List<Story>> searchStories(String keyword) async {
    final k = keyword.trim().toLowerCase();
    return _stories.where((s) => s.title.toLowerCase().contains(k)).toList();
  }

  @override
  Future<void> addStory(Story story) async {
    if (_findStory(story.title) != null) {
      throw const AppException('storyTitleTaken');
    }
    _stories.add(story);
    _storiesCtrl.add(null);
  }

  @override
  Future<void> updateStory(Story story, {String? oldTitle}) async {
    final oldKey = oldTitle ?? story.title;
    final index = _stories.indexWhere((s) => s.title == oldKey);
    if (index < 0) {
      await addStory(story);
      return;
    }
    if (oldKey != story.title) {
      _stories.removeAt(index);
            // Update the story title in related favorites and ratings.
      for (var i = 0; i < _favorites.length; i++) {
        if (_favorites[i].storyTitle == oldKey) {
          _favorites[i] = Favorite(
            username: _favorites[i].username,
            storyTitle: story.title,
          );
        }
      }
      for (var i = 0; i < _ratings.length; i++) {
        if (_ratings[i].storyTitle == oldKey) {
          _ratings[i] = Rating(
            id: _ratings[i].id,
            content: _ratings[i].content,
            username: _ratings[i].username,
            storyTitle: story.title,
          );
        }
      }
    }
    _stories[index] = story;
    _storiesCtrl.add(null);
    _favoritesCtrl.add(null);
    _ratingsCtrl.add(null);
  }

  @override
  Future<void> deleteStory(Story story) async {
    _stories.removeWhere((s) => s.title == story.title);
    _favorites.removeWhere((f) => f.storyTitle == story.title);
    _ratings.removeWhere((r) => r.storyTitle == story.title);
    _emitAll();
  }

    // ---------- Favorites ----------

  List<Story> _favoriteStories(String username) {
    final result = <Story>[];
    for (final f in _favorites) {
      if (f.username != username) continue;
      final story = _findStory(f.storyTitle);
      if (story != null) result.add(story);
    }
    return result;
  }

  @override
  Stream<List<Story>> watchFavorites(String username) async* {
    yield _favoriteStories(username);
    yield* _favoritesCtrl.stream.map((_) => _favoriteStories(username));
  }

  @override
  Future<List<Story>> getFavorites(String username) async => _favoriteStories(username);

  @override
  Future<void> toggleFavorite(Story story, String username) async {
    final favIndex = _favorites.indexWhere(
      (f) => f.username == username && f.storyTitle == story.title,
    );
    final storyIndex = _stories.indexWhere((s) => s.title == story.title);
    if (favIndex >= 0) {
      _favorites.removeAt(favIndex);
      if (storyIndex >= 0) {
        _stories[storyIndex] =
            _stories[storyIndex].copyWith(favoriteCount: _dec(_stories[storyIndex].favoriteCount));
      }
    } else {
      _favorites.add(Favorite(username: username, storyTitle: story.title));
      if (storyIndex >= 0) {
        _stories[storyIndex] =
            _stories[storyIndex].copyWith(favoriteCount: _stories[storyIndex].favoriteCount + 1);
      }
    }
    _storiesCtrl.add(null);
    _favoritesCtrl.add(null);
  }

    // ---------- Ratings ----------

  List<Rating> _ratingsFor(String title) =>
      _ratings.where((r) => r.storyTitle == title).toList();

  @override
  Stream<List<Rating>> watchRatings(String title) async* {
    yield _ratingsFor(title);
    yield* _ratingsCtrl.stream.map((_) => _ratingsFor(title));
  }

  @override
  Future<List<Rating>> getRatings(String title) async => _ratingsFor(title);

  @override
  Future<void> addRating(Rating rating) async {
    _ratings.add(Rating(
      id: 'dg${_ratings.length + 1}',
      content: rating.content,
      username: rating.username,
      storyTitle: rating.storyTitle,
    ));
    _ratingsCtrl.add(null);
  }

    // ---------- Accounts (Admin) ----------

  @override
  Stream<List<Account>> watchUsers() async* {
    yield List.unmodifiable(_accounts);
    yield* _usersCtrl.stream.map((_) => List.unmodifiable(_accounts));
  }

  @override
  Future<List<Account>> getUsers() async => List.unmodifiable(_accounts);

  @override
  Future<void> addUser(Account account) async {
    if (_findAccountByUsername(account.username) != null) {
      throw const AppException('usernameTaken');
    }
    if (_findAccountByEmail(account.email) != null) {
      throw const AppException('emailInUse');
    }
    _accounts.add(account);
    _usersCtrl.add(null);
  }

  @override
  Future<void> updateUser(Account account) async {
    final index = _accounts.indexWhere((a) => a.username == account.username);
    if (index < 0) throw const AppException('accountNotFound');
    _accounts[index] = account;
    if (_currentUser?.username == account.username) {
      _currentUser = account;
      _authCtrl.add(account);
    }
    _usersCtrl.add(null);
  }

  @override
  Future<void> deleteUser(Account account) async {
    _accounts.removeWhere((a) => a.username == account.username);
    final removedTitles = <String>[];
    for (final f in _favorites) {
      if (f.username == account.username) removedTitles.add(f.storyTitle);
    }
    _favorites.removeWhere((f) => f.username == account.username);
    for (final title in removedTitles) {
      final idx = _stories.indexWhere((s) => s.title == title);
      if (idx >= 0) {
        _stories[idx] = _stories[idx].copyWith(favoriteCount: _dec(_stories[idx].favoriteCount));
      }
    }
    _emitAll();
  }
}
