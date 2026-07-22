import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

/// Service responsible for local cache operations.
class CacheService {
  final SharedPreferences _prefs;

  CacheService(this._prefs);

  /// Saves the weather JSON string into local storage.
  Future<bool> saveWeather(String jsonString) async {
    return await _prefs.setString(AppConstants.cachedWeatherKey, jsonString);
  }

  /// Retrieves the cached weather JSON string.
  String? getCachedWeather() {
    return _prefs.getString(AppConstants.cachedWeatherKey);
  }

  /// Saves the selected language code (e.g., 'en' or 'ar').
  Future<bool> saveLanguageCode(String langCode) async {
    return await _prefs.setString('app_language_code', langCode);
  }

  /// Retrieves the saved language code, defaulting to 'en'.
  String getLanguageCode() {
    return _prefs.getString('app_language_code') ?? 'en';
  }

  /// Saves the selected theme mode ('light' or 'dark').
  Future<bool> saveThemeMode(String mode) async {
    return await _prefs.setString('app_theme_mode', mode);
  }

  /// Retrieves the saved theme mode ('light' or 'dark'), defaulting to 'dark'.
  String getThemeMode() {
    return _prefs.getString('app_theme_mode') ?? 'dark';
  }
}
