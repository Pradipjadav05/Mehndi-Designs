import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/category/presentation/pages/category_page.dart';
import '../../features/details/domain/entities/mehndi_design.dart';
import '../../features/details/presentation/pages/design_detail_page.dart';
import '../../features/downloads/presentation/pages/downloads_page.dart';
import '../../features/favorites/presentation/pages/favorites_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/notifications/presentation/pages/notifications_page.dart';
import '../../features/search/presentation/pages/search_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

class AppRouter {
  const AppRouter._();

  static const splash = '/';
  static const home = '/home';
  static const category = '/category/:categoryId';
  static const details = '/details/:designId';
  static const favorites = '/favorites';
  static const downloads = '/downloads';
  static const search = '/search';
  static const notifications = '/notifications';
  static const settings = '/settings';

  static final router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: home,
        name: 'home',
        pageBuilder: (context, state) {
          return _fadePage(state: state, child: const HomePage());
        },
      ),
      GoRoute(
        path: category,
        name: 'category',
        pageBuilder: (context, state) {
          return _fadePage(
            state: state,
            child: CategoryPage(
              categoryId: state.pathParameters['categoryId'] ?? '',
              categoryName: state.uri.queryParameters['name'],
            ),
          );
        },
      ),
      GoRoute(
        path: details,
        name: 'details',
        pageBuilder: (context, state) {
          return _fadePage(
            state: state,
            child: DesignDetailPage(
              designId: state.pathParameters['designId'] ?? '',
              heroTag: state.uri.queryParameters['heroTag'],
              initialDesign: state.extra is MehndiDesign
                  ? state.extra! as MehndiDesign
                  : null,
            ),
          );
        },
      ),
      GoRoute(
        path: favorites,
        name: 'favorites',
        pageBuilder: (context, state) {
          return _fadePage(state: state, child: const FavoritesPage());
        },
      ),
      GoRoute(
        path: downloads,
        name: 'downloads',
        pageBuilder: (context, state) {
          return _fadePage(state: state, child: const DownloadsPage());
        },
      ),
      GoRoute(
        path: search,
        name: 'search',
        pageBuilder: (context, state) {
          return _fadePage(state: state, child: const SearchPage());
        },
      ),
      GoRoute(
        path: notifications,
        name: 'notifications',
        pageBuilder: (context, state) {
          return _fadePage(state: state, child: const NotificationsPage());
        },
      ),
      GoRoute(
        path: settings,
        name: 'settings',
        pageBuilder: (context, state) {
          return _fadePage(state: state, child: const SettingsPage());
        },
      ),
    ],
  );

  static CustomTransitionPage<void> _fadePage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}
