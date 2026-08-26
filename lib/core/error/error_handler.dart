import 'package:flutter/foundation.dart';
import 'failures.dart';

/// Service for centralized error handling
class ErrorHandler {
  /// Maps exceptions to failures
  static Failure mapExceptionToFailure(dynamic exception) {
    if (exception is Failure) {
      return exception;
    }
    
    if (exception is FormatException) {
      return ValidationFailure('Error de formato: ${exception.message}');
    }
    
    if (exception is Exception) {
      final message = exception.toString();
      
      if (message.contains('SocketException') || 
          message.contains('Network') ||
          message.contains('connection')) {
        return NetworkFailure('Error de conexión. Verifica tu internet.');
      }
      
      if (message.contains('timeout')) {
        return NetworkFailure('Tiempo de espera agotado. Intenta nuevamente.');
      }
      
      if (message.contains('401') || message.contains('Unauthorized')) {
        return AuthFailure('No autorizado. Por favor inicia sesión.');
      }
      
      if (message.contains('403') || message.contains('Forbidden')) {
        return AuthFailure('Acceso denegado.');
      }
      
      if (message.contains('404') || message.contains('Not Found')) {
        return ServerFailure('Recurso no encontrado.');
      }
      
      if (message.contains('500') || message.contains('Server Error')) {
        return ServerFailure('Error del servidor. Intenta más tarde.');
      }
    }
    
    return UnknownFailure('Error desconocido: ${exception.toString()}');
  }
  
  /// Gets user-friendly error message in Spanish
  static String getErrorMessage(Failure failure) {
    return failure.message;
  }
  
  /// Logs error for debugging
  static void logError(dynamic error, [StackTrace? stackTrace]) {
    if (kDebugMode) {
      debugPrint('Error: $error');
      if (stackTrace != null) {
        debugPrint('StackTrace: $stackTrace');
      }
    }
  }
}

