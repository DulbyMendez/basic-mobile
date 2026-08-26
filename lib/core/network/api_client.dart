import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:basic_mobile/core/error/error_handler.dart';
import 'package:basic_mobile/core/storage/secure_storage_service.dart';
import 'package:basic_mobile/core/di/injection_container.dart';
import 'package:basic_mobile/features/auth/data/datasources/auth_local_data_source.dart';

/// Callback type for handling 401 errors (token expired)
typedef OnTokenExpired = Future<void> Function();

/// API Client for making HTTP requests
class ApiClient {
  static const String _tokenKey = 'auth_token';
  
  final Dio _dio;
  final SecureStorageService _secureStorage;
  final AuthLocalDataSource? _authLocalDataSource;
  final OnTokenExpired? _onTokenExpired;

  ApiClient({
    required String baseUrl,
    Duration? connectTimeout,
    Duration? receiveTimeout,
    SecureStorageService? secureStorage,
    AuthLocalDataSource? authLocalDataSource,
    OnTokenExpired? onTokenExpired,
  })  : _dio = Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: connectTimeout ?? const Duration(seconds: 30),
            receiveTimeout: receiveTimeout ?? const Duration(seconds: 30),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        ),
        _secureStorage = secureStorage ?? sl<SecureStorageService>(),
        _authLocalDataSource = authLocalDataSource,
        _onTokenExpired = onTokenExpired {
    _setupInterceptors();
  }

  /// Setup interceptors for authentication and error handling
  void _setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          try {
            // Get token from secure storage
            String? token;
            final authDataSource = _authLocalDataSource;
            if (authDataSource != null) {
              token = await authDataSource.getToken();
            } else {
              token = await _secureStorage.read(_tokenKey);
            }

            // Add authorization header if token exists
            if (token != null && token.isNotEmpty) {
              options.headers['Authorization'] = 'Bearer $token';
            }

            if (kDebugMode) {
              debugPrint('[ApiClient] ${options.method} ${options.path}');
              if (options.queryParameters.isNotEmpty) {
                debugPrint('[ApiClient] Query params: ${options.queryParameters}');
              }
            }
          } catch (e) {
            ErrorHandler.logError(e);
          }
          return handler.next(options);
        },
        onResponse: (response, handler) {
          if (kDebugMode) {
            debugPrint('[ApiClient] Response ${response.statusCode}: ${response.requestOptions.path}');
          }
          return handler.next(response);
        },
        onError: (error, handler) async {
          if (kDebugMode) {
            debugPrint('[ApiClient] Error: ${error.response?.statusCode} - ${error.requestOptions.path}');
            debugPrint('[ApiClient] Error message: ${error.message}');
          }

          // Handle 401 Unauthorized - Token expired or invalid
          if (error.response?.statusCode == 401) {
            if (kDebugMode) {
              debugPrint('🔒 [ApiClient] Token expirado (401), limpiando sesión...');
            }

            try {
              // Clear secure storage
              final authDataSource = _authLocalDataSource;
              if (authDataSource != null) {
                await authDataSource.clearAll();
              } else {
                await _secureStorage.delete(_tokenKey);
              }

              // Call custom callback if provided
              final onExpired = _onTokenExpired;
              if (onExpired != null) {
                await onExpired();
                if (kDebugMode) {
                  debugPrint('✅ [ApiClient] Callback onTokenExpired ejecutado');
                }
              }
            } catch (e) {
              ErrorHandler.logError(e);
            }
          }

          return handler.next(error);
        },
      ),
    );
  }

  /// GET request
  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
      return _processResponse(response);
    } catch (e) {
      ErrorHandler.logError(e);
      throw ErrorHandler.mapExceptionToFailure(e);
    }
  }

  /// POST request
  Future<Map<String, dynamic>> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      if (kDebugMode) {
        debugPrint('[ApiClient] POST $path');
      }
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return _processResponse(response);
    } catch (e) {
      ErrorHandler.logError(e);
      throw ErrorHandler.mapExceptionToFailure(e);
    }
  }

  /// PUT request
  Future<Map<String, dynamic>> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return _processResponse(response);
    } catch (e) {
      ErrorHandler.logError(e);
      throw ErrorHandler.mapExceptionToFailure(e);
    }
  }

  /// PATCH request
  Future<Map<String, dynamic>> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.patch(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return _processResponse(response);
    } catch (e) {
      ErrorHandler.logError(e);
      throw ErrorHandler.mapExceptionToFailure(e);
    }
  }

  /// DELETE request
  Future<Map<String, dynamic>> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return _processResponse(response);
    } catch (e) {
      ErrorHandler.logError(e);
      throw ErrorHandler.mapExceptionToFailure(e);
    }
  }

  /// Process response and return standardized format
  Map<String, dynamic> _processResponse(Response response) {
    if (response.data is Map<String, dynamic>) {
      final Map<String, dynamic> responseData = response.data as Map<String, dynamic>;
      
      return {
        'status': responseData['status'] ?? 'success',
        'message': responseData['message'] ?? '',
        'data': responseData['data'] ?? responseData,
      };
    } else if (response.data != null) {
      // If response is not a map, wrap it
      return {
        'status': 'success',
        'message': '',
        'data': response.data,
      };
    } else {
      return {
        'status': 'success',
        'message': '',
        'data': null,
      };
    }
  }

  /// Update base URL
  void updateBaseUrl(String newBaseUrl) {
    _dio.options.baseUrl = newBaseUrl;
  }

  /// Update headers
  void updateHeaders(Map<String, dynamic> headers) {
    _dio.options.headers.addAll(headers);
  }

  /// Clear all interceptors
  void clearInterceptors() {
    _dio.interceptors.clear();
    _setupInterceptors();
  }
}

