/// API Configuration
class ApiConfig {
  ApiConfig._();

  /// Base URL for the API
  /// TODO: Update this with your actual API base URL
  static const String baseUrl = 'https://api.example.com/api';
  
  /// Development/Staging base URL (optional)
  static const String devBaseUrl = 'http://192.168.1.51:3010/api';
  
  /// Production base URL
  static const String prodBaseUrl = 'https://api.example.com/api';
  
  /// Get base URL based on environment
  static String getBaseUrl({bool useDev = false}) {
    return useDev ? devBaseUrl : prodBaseUrl;
  }
}

