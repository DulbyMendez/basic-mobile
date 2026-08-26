import 'package:equatable/equatable.dart';
import 'package:basic_mobile/features/auth/domain/entities/user.dart';
import 'package:basic_mobile/features/auth/domain/entities/auth_credentials.dart';

/// Base class for auth states
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Loading state
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// Authenticated state
class AuthAuthenticated extends AuthState {
  final User user;

  const AuthAuthenticated(this.user);

  @override
  List<Object?> get props => [user];
}

/// Unauthenticated state
class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

/// Error state
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

/// State emitted when remembered credentials are retrieved
class RememberedCredentialsLoaded extends AuthState {
  final AuthCredentials credentials;

  const RememberedCredentialsLoaded(this.credentials);

  @override
  List<Object?> get props => [credentials];
}

