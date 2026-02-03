import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class LocalStore {
  static const String _contactsKey = 'contacts';

  /// Save a contact (Map-based)
  static Future<void> saveContact(Map<String, dynamic> contact) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> contacts = prefs.getStringList(_contactsKey) ?? [];
    contacts.add(jsonEncode(contact));
    await prefs.setStringList(_contactsKey, contacts);
  }

  /// Retrieve all contacts
  static Future<List<Map<String, dynamic>>> getContacts() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> contacts = prefs.getStringList(_contactsKey) ?? [];
    return contacts.map((c) => Map<String, dynamic>.from(jsonDecode(c))).toList();
  }

  /// Delete all contacts (optional utility)
  static Future<void> clearContacts() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_contactsKey);
  }
}
