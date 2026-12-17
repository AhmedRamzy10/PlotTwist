import 'package:go_router/go_router.dart';

import '/models/movie.dart';

import '/providers/auth_provider.dart';

import '/screens/home_screen.dart';
import '/screens/movie_details_screen.dart';
import '/screens/search_screen.dart';
import '/screens/profile_screen.dart';
import '/screens/watchlist_screen.dart';
import '/screens/watched_screen.dart';
import '/screens/liked_screen.dart';
import '/screens/login_screen.dart';
import '/screens/registration_screen.dart';

import '/widgets/main_navigation_shell.dart';

GoRouter createRouter(AuthProvider authProvider) {
  return GoRouter(
    initialLocation: '/register',

    refreshListenable: authProvider,

    redirect: (context, state) {
      if (!authProvider.isInitialized) {
        return null;
      }

      final isLoggedIn = authProvider.isLoggedIn;
      final location = state.matchedLocation;

      final isAuthScreen = location == '/register' || location == '/login';

      if (!isLoggedIn && !isAuthScreen) {
        return '/register';
      }

      if (isLoggedIn && isAuthScreen) {
        return '/home';
      }

      return null;
    },

    routes: [
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegistrationScreen(),
      ),

      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainNavigationShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      GoRoute(
        path: '/watchlist',
        builder: (context, state) => const WatchlistScreen(),
      ),

      GoRoute(
        path: '/watched',
        builder: (context, state) => const WatchedScreen(),
      ),

      GoRoute(path: '/liked', builder: (context, state) => const LikedScreen()),

      GoRoute(
        path: '/movie/:id',
        builder: (context, state) {
          final movie = state.extra as Movie;
          return MovieDetailsScreen(movie: movie);
        },
      ),
    ],
  );
}
