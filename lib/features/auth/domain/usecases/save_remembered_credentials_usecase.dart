import 'package:dartz/dartz.dart';
import 'package:basic_mobile/core/error/failures.dart';
import 'package:basic_mobile/features/auth/domain/entities/auth_credentials.dart';
import 'package:basic_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case to save or clear remembered credentials
class SaveRememberedCredentialsUseCase {
  final AuthRepository repository;

  SaveRememberedCredentialsUseCase(this.repository);

  Future<Either<Failure, void>> call({
    required AuthCredentials credentials,
    required bool rememberMe,
  }) async {
    if (rememberMe) {
      return await repository.saveRememberedCredentials(credentials);
    } else {
      return await repository.clearRememberedCredentials();
    }
  }
}
