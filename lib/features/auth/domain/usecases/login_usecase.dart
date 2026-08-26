import 'package:dartz/dartz.dart';
import 'package:basic_mobile/core/error/failures.dart';
import 'package:basic_mobile/features/auth/domain/entities/user.dart';
import 'package:basic_mobile/features/auth/domain/entities/auth_credentials.dart';
import 'package:basic_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for user login
class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<Failure, User>> call(AuthCredentials credentials) async {
    // Validate email format
    if (!_isValidEmail(credentials.email)) {
      return Left(ValidationFailure('Email inválido'));
    }

    // Validate password
    if (credentials.password.length < 6) {
      return Left(ValidationFailure('La contraseña debe tener al menos 6 caracteres'));
    }

    return await repository.login(credentials);
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}

