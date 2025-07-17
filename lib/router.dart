import 'package:go_router/go_router.dart';
import 'features/home/home_page.dart';
import 'features/profile/profile_page.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (_, __) => const HomePage(),
    ),
    GoRoute(
      path: '/profile/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return ProfilePage(userId: id);
      },
    ),
  ],
);
