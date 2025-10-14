import 'package:shared_preferences/shared_preferences.dart';

class UserPrefs {
  static const _key = 'user_data';

  static Future<void> saveUserData(String data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, data);
  }

  static Future<String?> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }
}
