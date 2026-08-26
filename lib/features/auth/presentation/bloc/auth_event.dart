import 'package:equatable/equatable.dart';
import 'package:basic_mobile/features/auth/domain/entities/auth_credentials.dart';

/// Base class for auth events
abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Event to login
class LoginRequested extends AuthEvent {
  final AuthCredentials credentials;
  final bool rememberMe;

  const LoginRequested(this.credentials, {this.rememberMe = false});

  @override
  List<Object?> get props => [credentials, rememberMe];
}

/// Event to logout
class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}

/// Event to check auth status
class CheckAuthStatus extends AuthEvent {
  const CheckAuthStatus();
}

/// Event to load remembered credentials for autofill
class LoadRememberedCredentials extends AuthEvent {
  const LoadRememberedCredentials();
}

