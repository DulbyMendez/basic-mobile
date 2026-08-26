import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:basic_mobile/core/di/injection_container.dart';
import 'package:basic_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:basic_mobile/features/auth/domain/usecases/login_usecase.dart';
import 'package:basic_mobile/features/auth/domain/usecases/logout_usecase.dart';
import 'package:basic_mobile/features/auth/domain/usecases/check_auth_status_usecase.dart';
import 'package:basic_mobile/features/auth/domain/usecases/get_remembered_credentials_usecase.dart';
import 'package:basic_mobile/features/auth/domain/usecases/save_remembered_credentials_usecase.dart';
import 'package:basic_mobile/features/auth/presentation/bloc/auth_event.dart';
import 'package:basic_mobile/features/auth/presentation/bloc/auth_state.dart';

/// BLoC for authentication
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;
  final CheckAuthStatusUseCase checkAuthStatusUseCase;
  final GetRememberedCredentialsUseCase getRememberedCredentialsUseCase;
  final SaveRememberedCredentialsUseCase saveRememberedCredentialsUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.logoutUseCase,
    required this.checkAuthStatusUseCase,
    GetRememberedCredentialsUseCase? getRememberedCredentialsUseCase,
    SaveRememberedCredentialsUseCase? saveRememberedCredentialsUseCase,
  })  : getRememberedCredentialsUseCase =
            getRememberedCredentialsUseCase ?? sl<GetRememberedCredentialsUseCase>(),
        saveRememberedCredentialsUseCase =
            saveRememberedCredentialsUseCase ?? sl<SaveRememberedCredentialsUseCase>(),
        super(const AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<CheckAuthStatus>(_onCheckAuthStatus);
    on<LoadRememberedCredentials>(_onLoadRememberedCredentials);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    
    final result = await loginUseCase(event.credentials);
    
    await result.fold(
      (failure) async => emit(AuthError(failure.message)),
      (user) async {
        await saveRememberedCredentialsUseCase(
          credentials: event.credentials,
          rememberMe: event.rememberMe,
        );
        emit(AuthAuthenticated(user));
      },
    );
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    
    final result = await logoutUseCase();
    
    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(const AuthUnauthenticated()),
    );
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatus event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    
    final result = await checkAuthStatusUseCase();
    
    result.fold(
      (failure) => emit(const AuthUnauthenticated()),
      (isAuthenticated) async {
        if (isAuthenticated) {
          // Get current user from repository
          final authRepo = sl<AuthRepository>();
          final userResult = await authRepo.getCurrentUser();
          userResult.fold(
            (failure) => emit(const AuthUnauthenticated()),
            (user) {
              if (user != null) {
                emit(AuthAuthenticated(user));
              } else {
                emit(const AuthUnauthenticated());
              }
            },
          );
        } else {
          emit(const AuthUnauthenticated());
        }
      },
    );
  }

  Future<void> _onLoadRememberedCredentials(
    LoadRememberedCredentials event,
    Emitter<AuthState> emit,
  ) async {
    final result = await getRememberedCredentialsUseCase();
    result.fold(
      (_) => null,
      (credentials) {
        if (credentials != null) {
          emit(RememberedCredentialsLoaded(credentials));
        }
      },
    );
  }
}

