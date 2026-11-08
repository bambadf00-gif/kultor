import 'package:go_router/go_router.dart';
import 'package:kultor/app/router/app_routes.dart';
import 'package:kultor/features/category/presentation/screen/category_screen.dart';
import 'package:kultor/features/home/presentation/screen/home_screen.dart';
import 'package:kultor/features/movie_details/presentation/screen/movie_detail.dart';
import 'package:kultor/features/onboarding/presentation/screens/welcome_page.dart';
import 'package:kultor/features/search/presentation/screen/search_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.welcome,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return navigationShell;
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.search,
              builder: (context, state) => const SearchScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.category,
              builder: (context, state) => const CategoryScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.welcome,
      builder: (context, state) => const WelcomePage(),
    ),
    GoRoute(
      path: AppRoutes.movieDetail,
      builder: (context, state) => const MovieDetail(),
    ),
  ],
);
