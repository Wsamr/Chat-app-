import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  static final SharedPreferencesAsync _prefs = SharedPreferencesAsync();
  static Future<void> saveData(String key, dynamic value) async {
    if (value is String) {
      await _prefs.setString(key, value);
    } else if (value is int) {
      await _prefs.setInt(key, value);
    } else if (value is double) {
      await _prefs.setDouble(key, value);
    } else if (value is bool) {
      await _prefs.setBool(key, value);
    }
  }

  static Future<dynamic> getData(String key, Type type) async {
    if (type == String) {
      return await _prefs.getString(key);
    } else if (type == int) {
      return await _prefs.getInt(key);
    } else if (type == double) {
      return await _prefs.getDouble(key);
    } else if (type == bool) {
      return await _prefs.getBool(key);
    }
  }

  static Future<void> removeData(String key) async {
    await _prefs.remove(key);
  }
}
