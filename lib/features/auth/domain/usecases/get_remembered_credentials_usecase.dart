import 'package:dartz/dartz.dart';
import 'package:basic_mobile/core/error/failures.dart';
import 'package:basic_mobile/features/auth/domain/entities/auth_credentials.dart';
import 'package:basic_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case to get remembered credentials
class GetRememberedCredentialsUseCase {
  final AuthRepository repository;

  GetRememberedCredentialsUseCase(this.repository);

  Future<Either<Failure, AuthCredentials?>> call() async {
    return await repository.getRememberedCredentials();
  }
}
