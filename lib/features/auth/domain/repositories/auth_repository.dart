import 'package:dartz/dartz.dart';
import 'package:basic_mobile/core/error/failures.dart';
import 'package:basic_mobile/features/auth/domain/entities/user.dart';
import 'package:basic_mobile/features/auth/domain/entities/auth_credentials.dart';

/// Authentication repository interface
abstract class AuthRepository {
  /// Login with email and password
  Future<Either<Failure, User>> login(AuthCredentials credentials);
  
  /// Logout current user
  Future<Either<Failure, void>> logout();
  
  /// Check if user is authenticated
  Future<Either<Failure, bool>> isAuthenticated();
  
  /// Get current user
  Future<Either<Failure, User?>> getCurrentUser();
  
  /// Save user session
  Future<Either<Failure, void>> saveSession(User user);
  
  /// Clear user session
  Future<Either<Failure, void>> clearSession();

  /// Save remembered credentials
  Future<Either<Failure, void>> saveRememberedCredentials(AuthCredentials credentials);

  /// Get remembered credentials
  Future<Either<Failure, AuthCredentials?>> getRememberedCredentials();

  /// Clear remembered credentials
  Future<Either<Failure, void>> clearRememberedCredentials();
}

