import 'package:basic_mobile/core/error/failures.dart';
import 'package:basic_mobile/features/auth/data/models/user_model.dart';
import 'package:basic_mobile/features/auth/data/models/auth_credentials_model.dart';

/// Remote data source for authentication (mock implementation)
abstract class AuthRemoteDataSource {
  Future<UserModel> login(AuthCredentialsModel credentials);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  // Mock implementation - in a real app, this would call an API
  @override
  Future<UserModel> login(AuthCredentialsModel credentials) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Mock validation - in production, this would be done by the backend
    if (credentials.email == 'test@test.com' && credentials.password == '123456') {
      return UserModel(
        id: '1',
        email: credentials.email,
        name: 'Usuario de Prueba',
        photoUrl: null,
      );
    }

    // Throw error for invalid credentials
    throw AuthFailure('Credenciales inválidas. Email o contraseña incorrectos.');
  }
}

