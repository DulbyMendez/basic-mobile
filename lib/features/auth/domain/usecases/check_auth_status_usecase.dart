import 'package:dartz/dartz.dart';
import 'package:basic_mobile/core/error/failures.dart';
import 'package:basic_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case to check authentication status
class CheckAuthStatusUseCase {
  final AuthRepository repository;

  CheckAuthStatusUseCase(this.repository);

  Future<Either<Failure, bool>> call() async {
    return await repository.isAuthenticated();
  }
}

