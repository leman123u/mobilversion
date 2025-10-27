import 'package:go_router/go_router.dart';
import 'features/home/ui/home_split_page.dart';
import 'features/users/ui/users_page.dart';
import 'features/blogs/ui/blogs_page.dart'; // <-- əlavə

final router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => const HomeSplitPage()),
    GoRoute(path: '/users', builder: (_, __) => const UsersPage()),
    GoRoute(path: '/blogs', builder: (_, __) => const BlogsPage()), // <-- BLOGS
  ],
);
