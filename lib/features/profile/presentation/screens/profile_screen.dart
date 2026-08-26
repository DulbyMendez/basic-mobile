import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:basic_mobile/core/di/injection_container.dart';
import 'package:basic_mobile/core/navigation/app_router.dart';
import 'package:basic_mobile/core/styles/app_colors.dart';
import 'package:basic_mobile/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:basic_mobile/features/profile/presentation/bloc/profile_event.dart';
import 'package:basic_mobile/features/profile/presentation/bloc/profile_state.dart';

/// Profile screen
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileBloc(
        logoutUseCase: sl(),
        authRepository: sl(),
      )..add(const LoadProfileData()),
      child: BlocListener<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileError && state.message == 'Usuario no encontrado') {
            // Navigate to login if user not found
            context.go(AppRouter.login);
          } else if (state is ProfileLogoutSuccess) {
            // Navigate to login after successful logout
            context.go(AppRouter.login);
          }
        },
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoading) {
              return Scaffold(
                appBar: AppBar(
                  title: const Text('Perfil'),
                ),
                body: const Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }

            if (state is ProfileError) {
              return Scaffold(
                appBar: AppBar(
                  title: const Text('Perfil'),
                ),
                body: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 64,
                        color: AppColors.error,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.message,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state is ProfileLoaded) {
              final user = state.user;
              
              return Scaffold(
                appBar: AppBar(
                  title: const Text('Perfil'),
                ),
                body: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 24),
                      CircleAvatar(
                        radius: 50,
                        child: Icon(
                          Icons.person,
                          size: 50,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        user.name ?? 'Usuario',
                        style: Theme.of(context).textTheme.headlineMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        user.email,
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 48),
                      Card(
                        child: ListTile(
                          leading: const Icon(Icons.email_outlined),
                          title: const Text('Email'),
                          subtitle: Text(user.email),
                        ),
                      ),
                      if (user.name != null) ...[
                        const SizedBox(height: 16),
                        Card(
                          child: ListTile(
                            leading: const Icon(Icons.person_outline),
                            title: const Text('Nombre'),
                            subtitle: Text(user.name!),
                          ),
                        ),
                      ],
                      const SizedBox(height: 48),
                      ElevatedButton.icon(
                        onPressed: () {
                          // Show confirmation dialog
                          showDialog(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              title: const Text('Cerrar Sesión'),
                              content: const Text('¿Estás seguro de que deseas cerrar sesión?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(dialogContext).pop(),
                                  child: const Text('Cancelar'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(dialogContext).pop();
                                    // Trigger logout - the listener will handle navigation
                                    context.read<ProfileBloc>().add(const ProfileLogoutRequested());
                                  },
                                  child: const Text('Cerrar Sesión'),
                                ),
                              ],
                            ),
                          );
                        },
                        icon: const Icon(Icons.logout),
                        label: const Text('Cerrar Sesión'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.error,
                          foregroundColor: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            return Scaffold(
              appBar: AppBar(
                title: const Text('Perfil'),
              ),
              body: const Center(
                child: Text('Estado desconocido'),
              ),
            );
          },
        ),
      ),
    );
  }
}

