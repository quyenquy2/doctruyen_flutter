import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';

import '../../core/utils/app_exception.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/story_repository.dart';
import '../../firebase_options.dart';
import '../models/banner_item.dart';
import '../models/rating.dart';
import '../models/account.dart';
import '../models/story.dart';
import '../models/favorite.dart';

/// Repository backed by Firebase Auth + Realtime Database (keeps the same
/// data structure as the original Android app).
///
/// Requires Firebase configuration before use
/// (see README: set `AppConfig.useFirebase = true` and run `flutterfire configure`).
class FirebaseRepository implements AuthRepository, StoryRepository {
  late final fb.FirebaseAuth _auth;
  late final DatabaseReference _root;
  Future<void>? _initFuture;

    /// Initializes Firebase exactly once; concurrent callers await this future.
  Future<void> _ensureInit() => _initFuture ??= _doInit();

  Future<void> _doInit() async {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    _auth = fb.FirebaseAuth.instance;
    _root = FirebaseDatabase.instance.ref();
  }

  DatabaseReference get _accountRef => _root.child('accounts');
  DatabaseReference get _storyRef => _root.child('stories');
  DatabaseReference get _favoriteRef => _root.child('favorites');
  DatabaseReference get _ratingRef => _root.child('ratings');
  DatabaseReference get _bannerRef => _root.child('banners');

  Map<String, dynamic> _mapOf(Object? value) => Map<String, dynamic>.from(value as Map);

  // ---------- Auth ----------

  @override
  Stream<Account?> authStateChanges() async* {
    await _ensureInit();
    yield* _auth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      return _findAccountByEmail(user.email ?? '');
    });
  }

  Future<Account?> _findAccountByEmail(String email) async {
    final snapshot = await _accountRef.get();
    for (final child in snapshot.children) {
      final account = Account.fromJson(_mapOf(child.value));
      if (account.email == email) return account;
    }
    return null;
  }

  @override
  Future<Account> login({required String email, required String password}) async {
    await _ensureInit();
    await _auth.signInWithEmailAndPassword(email: email.trim(), password: password);
    final account = await _findAccountByEmail(email.trim());
    if (account == null) throw const AppException('accountInfoNotFound');
    return account;
  }

  @override
  Future<void> register(Account account) async {
    await _ensureInit();
    await _auth.createUserWithEmailAndPassword(email: account.email, password: account.password);
    final existing = await _accountRef.child(account.username).get();
    if (existing.exists) {
            // The account already exists → keep its data (do not overwrite the role).
      return;
    }
        // The first account (when the DB is empty) becomes an admin by default.
    final snapshot = await _accountRef.get();
    final isFirstAccount = !snapshot.exists || snapshot.children.isEmpty;
    final effective = isFirstAccount ? account.copyWith(role: 1) : account;
    await _accountRef.child(effective.username).set(effective.toJson());
  }

  @override
  Future<void> resetPassword(String email) async {
    await _ensureInit();
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  @override
  Future<void> updateProfile(Account account, {String? currentPassword}) async {
    await _ensureInit();
    final user = _auth.currentUser;
    if (user == null) throw const AppException('notLoggedIn');
    if (currentPassword != null && user.email != account.email) {
      final credential =
          fb.EmailAuthProvider.credential(email: user.email ?? '', password: currentPassword);
      await user.reauthenticateWithCredential(credential);
      await user.verifyBeforeUpdateEmail(account.email);
    }
    await _accountRef.child(account.username).set(account.toJson());
  }

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _ensureInit();
    final user = _auth.currentUser;
    if (user == null) throw const AppException('notLoggedIn');
    final credential =
        fb.EmailAuthProvider.credential(email: user.email ?? '', password: currentPassword);
    await user.reauthenticateWithCredential(credential);
    await user.updatePassword(newPassword);
  }

  @override
  Future<void> signOut() async {
    await _ensureInit();
    await _auth.signOut();
  }

  // ---------- Banner ----------

  List<BannerItem> _bannersFrom(DataSnapshot snapshot) {
    final result = <BannerItem>[];
    for (final child in snapshot.children) {
      result.add(BannerItem.fromJson(_mapOf(child.value)));
    }
    return result;
  }

  @override
  Stream<List<BannerItem>> watchBanners() async* {
    await _ensureInit();
    yield* _bannerRef.onValue.map((event) => _bannersFrom(event.snapshot));
  }

  @override
  Future<List<BannerItem>> getBanners() async {
    await _ensureInit();
    return _bannersFrom(await _bannerRef.get());
  }

    // ---------- Stories ----------

  List<Story> _storiesFrom(DataSnapshot snapshot) {
    final result = <Story>[];
    for (final child in snapshot.children) {
      result.add(Story.fromJson(_mapOf(child.value)));
    }
    return result;
  }

  @override
  Stream<List<Story>> watchStories() async* {
    await _ensureInit();
    yield* _storyRef.onValue.map((event) => _storiesFrom(event.snapshot));
  }

  @override
  Future<List<Story>> getStories() async {
    await _ensureInit();
    return _storiesFrom(await _storyRef.get());
  }

  @override
  Future<List<Story>> searchStories(String keyword) async {
    final stories = await getStories();
    final k = keyword.trim().toLowerCase();
    return stories.where((s) => s.title.toLowerCase().contains(k)).toList();
  }

  @override
  Future<void> addStory(Story story) async {
    await _ensureInit();
    await _storyRef.child(story.title).set(story.toJson());
  }

  @override
  Future<void> updateStory(Story story, {String? oldTitle}) async {
    await _ensureInit();
    final oldKey = oldTitle ?? story.title;
    if (oldKey != story.title) {
      await _storyRef.child(oldKey).remove();
      final favSnap = await _favoriteRef.get();
      for (final child in favSnap.children) {
        final f = Favorite.fromJson(_mapOf(child.value));
        if (f.storyTitle == oldKey) await child.ref.update({'storyTitle': story.title});
      }
      final dgSnap = await _ratingRef.get();
      for (final child in dgSnap.children) {
        final d = Rating.fromJson(_mapOf(child.value));
        if (d.storyTitle == oldKey) await child.ref.update({'storyTitle': story.title});
      }
    }
    await _storyRef.child(story.title).set(story.toJson());
  }

  @override
  Future<void> deleteStory(Story story) async {
    await _ensureInit();
    await _storyRef.child(story.title).remove();
    final favSnap = await _favoriteRef.get();
    for (final child in favSnap.children) {
      final f = Favorite.fromJson(_mapOf(child.value));
      if (f.storyTitle == story.title) await child.ref.remove();
    }
    final dgSnap = await _ratingRef.get();
    for (final child in dgSnap.children) {
      final d = Rating.fromJson(_mapOf(child.value));
      if (d.storyTitle == story.title) await child.ref.remove();
    }
  }

    // ---------- Favorites ----------

  Future<List<Story>> _fetchFavorites(String username) async {
    final titles = <String>[];
    final snap = await _favoriteRef.get();
    for (final child in snap.children) {
      final f = Favorite.fromJson(_mapOf(child.value));
      if (f.username == username) titles.add(f.storyTitle);
    }
    final result = <Story>[];
    for (final title in titles) {
      final storySnap = await _storyRef.child(title).get();
      if (storySnap.exists) result.add(Story.fromJson(_mapOf(storySnap.value)));
    }
    return result;
  }

  @override
  Stream<List<Story>> watchFavorites(String username) async* {
    await _ensureInit();
    yield* _favoriteRef.onValue.asyncMap((event) => _fetchFavorites(username));
  }

  @override
  Future<List<Story>> getFavorites(String username) async {
    await _ensureInit();
    return _fetchFavorites(username);
  }

  @override
  Future<void> toggleFavorite(Story story, String username) async {
    await _ensureInit();
    final snap = await _favoriteRef.get();
    DataSnapshot? existing;
    for (final child in snap.children) {
      final f = Favorite.fromJson(_mapOf(child.value));
      if (f.username == username && f.storyTitle == story.title) {
        existing = child;
        break;
      }
    }
    final countRef = _storyRef.child(story.title).child('favoriteCount');
    final countSnap = await countRef.get();
    final current = (countSnap.value as num?)?.toInt() ?? 0;
    if (existing != null) {
      await existing.ref.remove();
      await countRef.set(current > 0 ? current - 1 : 0);
    } else {
      await _favoriteRef
          .push()
          .set(Favorite(username: username, storyTitle: story.title).toJson());
      await countRef.set(current + 1);
    }
  }

    // ---------- Ratings ----------

  List<Rating> _ratingsFrom(DataSnapshot snapshot) {
    final result = <Rating>[];
    for (final child in snapshot.children) {
      result.add(Rating.fromJson(_mapOf(child.value)));
    }
    return result;
  }

  @override
  Stream<List<Rating>> watchRatings(String title) async* {
    await _ensureInit();
    yield* _ratingRef.onValue.map(
      (event) => _ratingsFrom(event.snapshot).where((r) => r.storyTitle == title).toList(),
    );
  }

  @override
  Future<List<Rating>> getRatings(String title) async {
    await _ensureInit();
    final snap = await _ratingRef.get();
    return _ratingsFrom(snap).where((r) => r.storyTitle == title).toList();
  }

  @override
  Future<void> addRating(Rating rating) async {
    await _ensureInit();
    final ref = _ratingRef.push();
    await ref.set(Rating(
      id: ref.key ?? '',
      content: rating.content,
      username: rating.username,
      storyTitle: rating.storyTitle,
    ).toJson());
  }

    // ---------- Accounts (Admin) ----------

  List<Account> _usersFrom(DataSnapshot snapshot) {
    final result = <Account>[];
    for (final child in snapshot.children) {
      result.add(Account.fromJson(_mapOf(child.value)));
    }
    return result;
  }

  @override
  Stream<List<Account>> watchUsers() async* {
    await _ensureInit();
    yield* _accountRef.onValue.map((event) => _usersFrom(event.snapshot));
  }

  @override
  Future<List<Account>> getUsers() async {
    await _ensureInit();
    return _usersFrom(await _accountRef.get());
  }

  @override
  Future<void> addUser(Account account) async {
    await _ensureInit();
    await _auth.createUserWithEmailAndPassword(email: account.email, password: account.password);
    await _accountRef.child(account.username).set(account.toJson());
  }

  @override
  Future<void> updateUser(Account account) async {
    await _ensureInit();
    await _accountRef.child(account.username).set(account.toJson());
  }

  @override
  Future<void> deleteUser(Account account) async {
    await _ensureInit();
    await _accountRef.child(account.username).remove();
    final snap = await _favoriteRef.get();
    for (final child in snap.children) {
      final f = Favorite.fromJson(_mapOf(child.value));
      if (f.username == account.username) {
        final countRef = _storyRef.child(f.storyTitle).child('favoriteCount');
        final countSnap = await countRef.get();
        final current = (countSnap.value as num?)?.toInt() ?? 0;
        await countRef.set(current > 0 ? current - 1 : 0);
        await child.ref.remove();
      }
    }
  }
}
