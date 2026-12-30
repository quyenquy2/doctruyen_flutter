import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/about/about_screen.dart';
import '../features/admin/account_edit_screen.dart';
import '../features/admin/admin_accounts_screen.dart';
import '../features/admin/admin_stories_screen.dart';
import '../features/admin/story_edit_screen.dart';
import '../features/all_stories/all_stories_screen.dart';
import '../features/auth/forgot_password_screen.dart';
import '../features/auth/login/login_screen.dart';
import '../features/auth/register/register_screen.dart';
import '../features/favorites/favorites_screen.dart';
import '../features/home/home_screen.dart';
import '../features/profile/change_password_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/profile/update_profile_screen.dart';
import '../features/ratings/ratings_screen.dart';
import '../features/search/search_screen.dart';
import '../features/story/story_detail_screen.dart';
import '../l10n/app_localizations.dart';
import 'auth_controller.dart';

/// Simple listenable so the router knows when the sign-in state changes.
class _AuthRefreshNotifier extends ChangeNotifier {
  void refresh() => notifyListeners();
}

/// App-wide navigation configuration.
///
/// Uses `refreshListenable` so the router re-evaluates `redirect` whenever
/// the sign-in state changes, without recreating the router (keeps the
/// navigation stack intact when the profile is updated).
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _AuthRefreshNotifier();
  ref.listen(authControllerProvider, (_, _) => refresh.refresh());
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/login',
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      final path = state.uri.path;
      final isPublic = path == '/login' || path == '/register' || path == '/forgot';
      if (!auth.isLoggedIn) return isPublic ? null : '/login';
      if (isPublic) return '/home';
      if (path.startsWith('/admin') && !auth.isAdmin) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/register', builder: (_, _) => const RegisterScreen()),
      GoRoute(path: '/forgot', builder: (_, _) => const ForgotPasswordScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: '/home', builder: (_, _) => const HomeScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/search', builder: (_, _) => const SearchScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/favorites', builder: (_, _) => const FavoritesScreen())],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/profile', builder: (_, _) => const ProfileScreen())],
          ),
        ],
      ),
      GoRoute(path: '/all', builder: (_, _) => const AllStoriesScreen()),
      GoRoute(
        path: '/story/:title',
        builder: (context, state) =>
            StoryDetailScreen(title: state.pathParameters['title'] ?? ''),
      ),
      GoRoute(
        path: '/story/:title/ratings',
        builder: (context, state) =>
            RatingsScreen(title: state.pathParameters['title'] ?? ''),
      ),
      GoRoute(path: '/account/update', builder: (_, _) => const UpdateProfileScreen()),
      GoRoute(path: '/account/password', builder: (_, _) => const ChangePasswordScreen()),
      GoRoute(path: '/about', builder: (_, _) => const AboutScreen()),
      GoRoute(path: '/admin/stories', builder: (_, _) => const AdminStoriesScreen()),
      GoRoute(
        path: '/admin/stories/edit',
        builder: (context, state) =>
            StoryEditScreen(title: state.uri.queryParameters['title']),
      ),
      GoRoute(path: '/admin/accounts', builder: (_, _) => const AdminAccountsScreen()),
      GoRoute(
        path: '/admin/accounts/edit',
        builder: (context, state) =>
            AccountEditScreen(username: state.uri.queryParameters['username']),
      ),
    ],
  );
});

/// Main shell with the bottom navigation bar (4 tabs).
class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.homeTab,
          ),
          NavigationDestination(
            icon: const Icon(Icons.search),
            label: l10n.searchTitle,
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite_outline),
            selectedIcon: const Icon(Icons.favorite),
            label: l10n.favoritesTitle,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: l10n.profileTitle,
          ),
        ],
      ),
    );
  }
}
