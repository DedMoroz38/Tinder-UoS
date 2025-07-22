import 'package:dating_front/features/auth/auth_service.dart';
import 'package:dating_front/features/auth/login_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'features/home/home_page.dart';
import 'features/profile/profile_page.dart';
import 'shared/widgets/scaffold_with_nav_bar.dart';

final router = GoRouter(
  refreshListenable: ValueNotifier<bool>(false),
  redirect: (context, state) async {
    final authService = AuthService();
    final isAuthenticated = await authService.isAuthenticated();
    final isLoggingIn = state.matchedLocation == '/login';

    if (!isAuthenticated && !isLoggingIn) {
      return '/login';
    }

    if (isAuthenticated && isLoggingIn) {
      return '/';
    }

    // if (state.matchedLocation == '/profile') {
    //   final canAccessProfile = await authService.checkProfile();
    //   if (!canAccessProfile) {
    //     await authService.logout();
    //     return '/login';
    //   }
    // }

    return null;
  },
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return ScaffoldWithNavBar(child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => const HomePage(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) {
            return const ProfilePage();
          },
        ),
      ],
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
  ],
);
