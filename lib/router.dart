import 'package:go_router/go_router.dart';
import 'features/home/home_page.dart';
import 'features/profile/profile_page.dart';
import 'shared/widgets/scaffold_with_nav_bar.dart';

final router = GoRouter(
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
  ],
);
