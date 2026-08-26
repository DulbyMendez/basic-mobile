import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:basic_mobile/core/di/injection_container.dart';
import 'package:basic_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:basic_mobile/core/navigation/app_router.dart';

/// Route guard to check authentication
Future<String?> authGuard(BuildContext context, GoRouterState state) async {
  final authRepo = sl<AuthRepository>();
  final isAuthenticated = await authRepo.isAuthenticated();
  
  return isAuthenticated.fold(
    (failure) => AppRouter.login,
    (authenticated) {
      // If trying to access login while authenticated, redirect to home
      if (state.uri.path == AppRouter.login && authenticated) {
        return AppRouter.home;
      }
      // If trying to access protected routes while not authenticated, redirect to login
      if (!authenticated && _isProtectedRoute(state.uri.path)) {
        return AppRouter.login;
      }
      return null; // Allow navigation
    },
  );
}

/// Check if route is protected (requires authentication)
bool _isProtectedRoute(String path) {
  final protectedRoutes = [
    AppRouter.home,
    AppRouter.menu1,
    AppRouter.menu2,
    AppRouter.menu3,
    AppRouter.profile,
  ];
  return protectedRoutes.contains(path);
}

