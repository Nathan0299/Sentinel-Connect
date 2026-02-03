import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyLastScan = 'last_scan';

  Future<void> saveLastScan(String data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLastScan, data);
  }

  Future<String?> getLastScan() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyLastScan);
  }
}
