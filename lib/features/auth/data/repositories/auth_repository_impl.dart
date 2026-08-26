import 'package:dartz/dartz.dart';
import 'package:basic_mobile/core/error/failures.dart';
import 'package:basic_mobile/core/error/error_handler.dart';
import 'package:basic_mobile/features/auth/domain/entities/user.dart';
import 'package:basic_mobile/features/auth/domain/entities/auth_credentials.dart';
import 'package:basic_mobile/features/auth/domain/repositories/auth_repository.dart';
import 'package:basic_mobile/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:basic_mobile/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:basic_mobile/features/auth/data/models/user_model.dart';
import 'package:basic_mobile/features/auth/data/models/auth_credentials_model.dart';

/// Implementation of AuthRepository
class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource localDataSource;
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, User>> login(AuthCredentials credentials) async {
    try {
      final credentialsModel = AuthCredentialsModel(
        email: credentials.email,
        password: credentials.password,
      );

      final userModel = await remoteDataSource.login(credentialsModel);
      
      // Save user and token locally
      await localDataSource.saveUser(userModel);
      await localDataSource.saveToken('mock_token_${userModel.id}');
      
      return Right(userModel);
    } catch (e) {
      ErrorHandler.logError(e);
      final failure = ErrorHandler.mapExceptionToFailure(e);
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.clearAll();
      return const Right(null);
    } catch (e) {
      ErrorHandler.logError(e);
      final failure = ErrorHandler.mapExceptionToFailure(e);
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, bool>> isAuthenticated() async {
    try {
      final user = await localDataSource.getUser();
      final token = await localDataSource.getToken();
      
      // Check if user and token exist
      if (user == null || token == null) {
        return const Right(false);
      }
      
      // Check if token is still valid
      final isTokenValid = await localDataSource.isTokenValid();
      
      // If token is expired, clear session and return false
      if (!isTokenValid) {
        await localDataSource.clearAll();
        return const Right(false);
      }
      
      return const Right(true);
    } catch (e) {
      ErrorHandler.logError(e);
      final failure = ErrorHandler.mapExceptionToFailure(e);
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, User?>> getCurrentUser() async {
    try {
      final user = await localDataSource.getUser();
      return Right(user);
    } catch (e) {
      ErrorHandler.logError(e);
      final failure = ErrorHandler.mapExceptionToFailure(e);
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, void>> saveSession(User user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      await localDataSource.saveUser(userModel);
      return const Right(null);
    } catch (e) {
      ErrorHandler.logError(e);
      final failure = ErrorHandler.mapExceptionToFailure(e);
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, void>> clearSession() async {
    try {
      await localDataSource.clearAll();
      return const Right(null);
    } catch (e) {
      ErrorHandler.logError(e);
      final failure = ErrorHandler.mapExceptionToFailure(e);
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, void>> saveRememberedCredentials(AuthCredentials credentials) async {
    try {
      await localDataSource.saveRememberedCredentials(credentials.email, credentials.password);
      return const Right(null);
    } catch (e) {
      ErrorHandler.logError(e);
      final failure = ErrorHandler.mapExceptionToFailure(e);
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, AuthCredentials?>> getRememberedCredentials() async {
    try {
      final credentialsModel = await localDataSource.getRememberedCredentials();
      if (credentialsModel == null) return const Right(null);
      return Right(AuthCredentials(
        email: credentialsModel.email,
        password: credentialsModel.password,
      ));
    } catch (e) {
      ErrorHandler.logError(e);
      final failure = ErrorHandler.mapExceptionToFailure(e);
      return Left(failure);
    }
  }

  @override
  Future<Either<Failure, void>> clearRememberedCredentials() async {
    try {
      await localDataSource.clearRememberedCredentials();
      return const Right(null);
    } catch (e) {
      ErrorHandler.logError(e);
      final failure = ErrorHandler.mapExceptionToFailure(e);
      return Left(failure);
    }
  }
}

