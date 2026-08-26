import 'package:shared_preferences/shared_preferences.dart';

/// Service for local storage (preferences, non-sensitive data)
class LocalStorageService {
  SharedPreferences? _prefs;

  /// Initialize the service
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Ensure preferences are initialized
  Future<void> _ensureInitialized() async {
    if (_prefs == null) {
      await init();
    }
  }

  /// Save a string value
  Future<bool> saveString(String key, String value) async {
    await _ensureInitialized();
    return await _prefs!.setString(key, value);
  }

  /// Read a string value
  Future<String?> readString(String key) async {
    await _ensureInitialized();
    return _prefs!.getString(key);
  }

  /// Save an integer value
  Future<bool> saveInt(String key, int value) async {
    await _ensureInitialized();
    return await _prefs!.setInt(key, value);
  }

  /// Read an integer value
  Future<int?> readInt(String key) async {
    await _ensureInitialized();
    return _prefs!.getInt(key);
  }

  /// Save a boolean value
  Future<bool> saveBool(String key, bool value) async {
    await _ensureInitialized();
    return await _prefs!.setBool(key, value);
  }

  /// Read a boolean value
  Future<bool?> readBool(String key) async {
    await _ensureInitialized();
    return _prefs!.getBool(key);
  }

  /// Save a double value
  Future<bool> saveDouble(String key, double value) async {
    await _ensureInitialized();
    return await _prefs!.setDouble(key, value);
  }

  /// Read a double value
  Future<double?> readDouble(String key) async {
    await _ensureInitialized();
    return _prefs!.getDouble(key);
  }

  /// Remove a value
  Future<bool> remove(String key) async {
    await _ensureInitialized();
    return await _prefs!.remove(key);
  }

  /// Clear all values
  Future<bool> clear() async {
    await _ensureInitialized();
    return await _prefs!.clear();
  }

  /// Check if a key exists
  Future<bool> containsKey(String key) async {
    await _ensureInitialized();
    return _prefs!.containsKey(key);
  }

  /// Get all keys
  Future<Set<String>> getAllKeys() async {
    await _ensureInitialized();
    return _prefs!.getKeys();
  }
}

