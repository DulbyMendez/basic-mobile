import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:basic_mobile/core/di/injection_container.dart' as di;
import 'package:basic_mobile/core/navigation/app_router.dart';
import 'package:basic_mobile/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:basic_mobile/features/auth/presentation/bloc/auth_event.dart';
import 'package:basic_mobile/features/auth/presentation/bloc/auth_state.dart';

/// Splash screen that checks authentication status
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final bloc = AuthBloc(
          loginUseCase: di.sl(),
          logoutUseCase: di.sl(),
          checkAuthStatusUseCase: di.sl(),
        );
        bloc.add(const CheckAuthStatus());
        return bloc;
      },
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            // Navigate to home
            context.go(AppRouter.home);
          } else if (state is AuthUnauthenticated) {
            // Navigate to login
            context.go(AppRouter.login);
          }
        },
        child: const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ),
    );
  }
}

