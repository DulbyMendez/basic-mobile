import 'dart:convert';
import 'package:basic_mobile/core/storage/secure_storage_service.dart';
import 'package:basic_mobile/core/storage/local_storage_service.dart';
import 'package:basic_mobile/features/auth/data/models/user_model.dart';
import 'package:basic_mobile/features/auth/data/models/auth_credentials_model.dart';

/// Local data source for authentication
abstract class AuthLocalDataSource {
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getUser();
  Future<void> saveToken(String token, {DateTime? expirationDate});
  Future<String?> getToken();
  Future<DateTime?> getTokenExpiration();
  Future<bool> isTokenValid();
  Future<void> clearAll();
  Future<void> saveRememberedCredentials(String email, String password);
  Future<AuthCredentialsModel?> getRememberedCredentials();
  Future<void> clearRememberedCredentials();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SecureStorageService secureStorage;
  final LocalStorageService localStorage;

  static const String _userKey = 'user';
  static const String _tokenKey = 'auth_token';
  static const String _tokenExpirationKey = 'auth_token_expiration';
  static const String _rememberedEmailKey = 'remembered_email';
  static const String _rememberedPasswordKey = 'remembered_password';

  AuthLocalDataSourceImpl({
    required this.secureStorage,
    required this.localStorage,
  });

  @override
  Future<void> saveUser(UserModel user) async {
    final userJson = jsonEncode(user.toJson());
    await secureStorage.save(_userKey, userJson);
  }

  @override
  Future<UserModel?> getUser() async {
    final userJson = await secureStorage.read(_userKey);
    if (userJson == null) return null;
    
    try {
      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      return UserModel.fromJson(userMap);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveToken(String token, {DateTime? expirationDate}) async {
    await secureStorage.save(_tokenKey, token);
    
    // Save expiration date (default: 24 hours from now if not provided)
    final expiration = expirationDate ?? DateTime.now().add(const Duration(hours: 24));
    await secureStorage.save(
      _tokenExpirationKey,
      expiration.toIso8601String(),
    );
  }

  @override
  Future<String?> getToken() async {
    return await secureStorage.read(_tokenKey);
  }

  @override
  Future<DateTime?> getTokenExpiration() async {
    final expirationString = await secureStorage.read(_tokenExpirationKey);
    if (expirationString == null) return null;
    
    try {
      return DateTime.parse(expirationString);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<bool> isTokenValid() async {
    final token = await getToken();
    if (token == null) return false;
    
    final expiration = await getTokenExpiration();
    if (expiration == null) return false;
    
    // Check if token is still valid (not expired)
    return DateTime.now().isBefore(expiration);
  }

  @override
  Future<void> clearAll() async {
    await secureStorage.delete(_userKey);
    await secureStorage.delete(_tokenKey);
    await secureStorage.delete(_tokenExpirationKey);
  }

  @override
  Future<void> saveRememberedCredentials(String email, String password) async {
    await secureStorage.save(_rememberedEmailKey, email);
    await secureStorage.save(_rememberedPasswordKey, password);
  }

  @override
  Future<AuthCredentialsModel?> getRememberedCredentials() async {
    final email = await secureStorage.read(_rememberedEmailKey);
    final password = await secureStorage.read(_rememberedPasswordKey);
    if (email != null && password != null && email.isNotEmpty && password.isNotEmpty) {
      return AuthCredentialsModel(email: email, password: password);
    }
    return null;
  }

  @override
  Future<void> clearRememberedCredentials() async {
    await secureStorage.delete(_rememberedEmailKey);
    await secureStorage.delete(_rememberedPasswordKey);
  }
}

