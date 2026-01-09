import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/basic_info.screen.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/select_country.screen.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/signup.screen.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/username.screen.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/create_password.screen.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/account_success.screen.dart';
import 'package:niklaar_fintech_smartrob/features/onboarding/presentation/pages/onboarding.screen.dart';
import 'package:niklaar_fintech_smartrob/features/home/presentation/pages/home.screen.dart';
import 'package:niklaar_fintech_smartrob/features/splash_screen/presentation/screens/splash.screen.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Helper function to build a page with a fade transition.
///
/// This provides a smooth visual experience when navigating between screens.
CustomTransitionPage<T> _buildFadeTransitionPage<T>({
  required Widget child,
  required LocalKey key,
}) {
  return CustomTransitionPage<T>(
    key: key,
    child: child,
    transitionDuration: const Duration(milliseconds: 200),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}

/// The main routing configuration for the application.
///
/// Uses [GoRouter] to manage navigation. All routes use the fade transition
/// defined in [_buildFadeTransitionPage].
final GoRouter router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: SplashScreen.path,
  routes: [
    /// 🌊 Splash & Onboarding
    GoRoute(
      path: MainOnboardingScreen.path,
      pageBuilder: (context, state) => _buildFadeTransitionPage(
        child: MainOnboardingScreen(),
        key: state.pageKey,
      ),
    ),

    GoRoute(
      path: '/',
      pageBuilder: (context, state) =>
          _buildFadeTransitionPage(child: HomeScreen(), key: state.pageKey),
    ),

    /// 💳 Auth
    ///
    GoRoute(
      path: SplashScreen.path,
      pageBuilder: (context, state) => _buildFadeTransitionPage(
        child: const SplashScreen(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: UsernameScreen.path,
      pageBuilder: (context, state) => _buildFadeTransitionPage(
        child: const UsernameScreen(),
        key: state.pageKey,
      ),
    ),

    GoRoute(
      path: CreatePasswordScreen.path,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return _buildFadeTransitionPage(
          child: CreatePasswordScreen(extra: extra),
          key: state.pageKey,
        );
      },
    ),
    GoRoute(
      path: AccountSuccessScreen.path,
      pageBuilder: (context, state) => _buildFadeTransitionPage(
        child: const AccountSuccessScreen(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: SignUpScreen.path,
      pageBuilder: (context, state) => _buildFadeTransitionPage(
        child: const SignUpScreen(),
        key: state.pageKey,
      ),
    ),

    GoRoute(
      path: BasicInfoScreen.path,
      pageBuilder: (context, state) => _buildFadeTransitionPage(
        child: const BasicInfoScreen(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: HomeScreen.path,
      pageBuilder: (context, state) => _buildFadeTransitionPage(
        child: const HomeScreen(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: SelectCountryScreen.path,
      pageBuilder: (context, state) => _buildFadeTransitionPage(
        child: const SelectCountryScreen(),
        key: state.pageKey,
      ),
    ),
  ],
);
