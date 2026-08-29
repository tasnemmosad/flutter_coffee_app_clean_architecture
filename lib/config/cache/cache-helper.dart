
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static late SharedPreferences prefs;
  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveData({required String key, required dynamic value}) async {
    if (value is String) {
      await prefs.setString(key, value);
    } else if (value is int) {
      await prefs.setInt(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    } else if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is List<String>) {
      await prefs.setStringList(key, value);
    } else {
      throw UnsupportedError('Unsupported type');
    }
  }

  static String ?getString({required String key}) {
    return prefs.getString(key);
  }
    static int? getInt({required String key}) {
    return prefs.getInt(key);
  }
  static double? getDouble({required String key}) {
    return prefs.getDouble(key);
  }
  static bool? getBool({required String key}) {
    return prefs.getBool(key);
  }
   static List<String>?getStringList({required String key}) {
    return prefs.getStringList(key);
  }
}
