import 'package:shared_preferences/shared_preferences.dart';

/// Service for one-time flags like onboarding or login state
class LocalStorageService {
  static Future<void> setOnboarded(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isOnboarded', value);
  }

  static Future<bool> isOnboarded() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isOnboarded') ?? false;
  }

  static Future<void> setLoggedIn(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', value);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ?? false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('isLoggedIn');
  }
}

/// Global SharedPreferences helper for key/value pairs
class AppSharedPrefs {
  static late SharedPreferences _prefs;

  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Save a bool
  static Future<void> setBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  // Get a bool
  static bool getBool(String key) {
    return _prefs.getBool(key) ?? false;
  }

  // Save a string
  static Future<void> setString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  // Get a string
  static String getString(String key) {
    return _prefs.getString(key) ?? "";
  }

  // Save a int
  static Future<void> setInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  // Get a int
  static int getInt(String key) {
    return _prefs.getInt(key) ?? 0;
  }

  // Clear all prefs
  static Future<void> clearAll() async {
    await _prefs.clear();
  }

  // Clear only login data
  static Future<void> clearSharedData() async {
    await Future.wait([
      _prefs.remove(AppSharedKeys.isLoggedIn),
      _prefs.remove(AppSharedKeys.token),
    ]);
  }
}

/// Keys used in SharedPreferences
class AppSharedKeys {
  static const String onboardingComplete = "onboardingComplete";
  static const String isLoggedIn = "isLoggedIn";
  static const String token = 'token';
  static const String userId = 'userId';
  static const String mobile = 'mobile';
  static const String uId = 'uId';
}
