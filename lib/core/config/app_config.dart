/// Application configuration
/// Centralized configuration for app identifiers and other settings
/// 
/// IMPORTANT: After changing bundleId here, you must also update:
/// - android/app/build.gradle.kts (namespace and applicationId)
/// - ios/Runner.xcodeproj/project.pbxproj (PRODUCT_BUNDLE_IDENTIFIER)
/// 
/// Or use the helper script: flutter pub run update_bundle_id
class AppConfig {
  AppConfig._();

  /// Bundle identifier / Application ID
  /// Change this value to update both Android and iOS bundle identifiers
  /// Format: com.company.appname
  /// 
  /// Current value: com.example.basic_mobile
  /// 
  /// To change:
  /// 1. Update this value
  /// 2. Update android/app/build.gradle.kts (namespace and applicationId)
  /// 3. Update ios/Runner.xcodeproj/project.pbxproj (PRODUCT_BUNDLE_IDENTIFIER)
  static const String bundleId = 'com.example.basic_mobile';
  
  /// App display name
  static const String appName = 'Basic Mobile';
  
  /// App description
  static const String appDescription = 'A new Flutter project.';
  
  /// App version (semantic versioning: major.minor.patch)
  static const String appVersion = '0.1.0';
  
  /// Build number (increment for each release)
  static const int buildNumber = 1;
}
