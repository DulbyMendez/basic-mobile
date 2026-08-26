import 'package:go_router/go_router.dart';
import 'package:basic_mobile/features/auth/presentation/screens/login_screen.dart';
import 'package:basic_mobile/features/auth/presentation/screens/splash_screen.dart';
import 'package:basic_mobile/features/home/presentation/screens/home_screen.dart';
import 'package:basic_mobile/features/menu1/presentation/screens/menu1_screen.dart';
import 'package:basic_mobile/features/menu2/presentation/screens/menu2_screen.dart';
import 'package:basic_mobile/features/menu3/presentation/screens/menu3_screen.dart';
import 'package:basic_mobile/features/profile/presentation/screens/profile_screen.dart';
import 'package:basic_mobile/core/widgets/main_navigation.dart';
import 'package:basic_mobile/core/navigation/route_guards.dart';

/// Route paths
class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String menu1 = '/menu1';
  static const String menu2 = '/menu2';
  static const String menu3 = '/menu3';
  static const String profile = '/profile';
}

/// Router configuration
final GoRouter router = GoRouter(
  initialLocation: AppRouter.splash,
  routes: [
    GoRoute(
      path: AppRouter.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRouter.login,
      builder: (context, state) => const LoginScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => MainNavigation(child: child),
      routes: [
        GoRoute(
          path: AppRouter.home,
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: AppRouter.menu1,
          builder: (context, state) => const Menu1Screen(),
        ),
        GoRoute(
          path: AppRouter.menu2,
          builder: (context, state) => const Menu2Screen(),
        ),
        GoRoute(
          path: AppRouter.menu3,
          builder: (context, state) => const Menu3Screen(),
        ),
        GoRoute(
          path: AppRouter.profile,
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
  ],
  redirect: authGuard,
);

