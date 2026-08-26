import 'package:basic_mobile/features/auth/domain/entities/auth_credentials.dart';

/// Auth credentials model (data layer)
class AuthCredentialsModel extends AuthCredentials {
  const AuthCredentialsModel({
    required super.email,
    required super.password,
  });

  /// Create AuthCredentialsModel from JSON
  factory AuthCredentialsModel.fromJson(Map<String, dynamic> json) {
    return AuthCredentialsModel(
      email: json['email'] as String,
      password: json['password'] as String,
    );
  }

  /// Convert AuthCredentialsModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}

