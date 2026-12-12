import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:ironlife/features/home/presentation/home_screen.dart';
import 'package:ironlife/features/shared/presentation/app_settings_screen.dart';
import 'package:ironlife/features/shared/presentation/splash_screen.dart';

/// Route paths for the foundation app. Feature routes will be added
/// here (or registered by their feature modules) as features are built.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String home = '/';
  static const String settings = '/settings';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        name: 'settings',
        builder: (context, state) => const AppSettingsScreen(),
      ),
    ],
  );
});
