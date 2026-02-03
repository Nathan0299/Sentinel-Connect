// lib/utils/file_utils.dart
class FileUtils {
  static Map<String, dynamic> contactToJson(String name, String phone, String email) {
    return {
      "name": name,
      "phone": phone,
      "email": email,
      "timestamp": DateTime.now().toIso8601String(),
    };
  }
}

