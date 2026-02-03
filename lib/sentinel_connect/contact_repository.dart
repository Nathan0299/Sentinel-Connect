// lib/sentinel_connect/contact_repository.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/contact.dart';

class ContactRepository {
  static const _storageKey = 'sentinel_contacts_v1';
  ContactRepository._();
  static final ContactRepository instance = ContactRepository._();

  Future<List<Contact>> getAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return [];
    final List<dynamic> list = jsonDecode(raw);
    return list.map((e) => Contact.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  Future<void> save(Contact contact) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getAll();
    final idx = items.indexWhere((c) => c.id == contact.id);
    if (idx >= 0) {
      items[idx] = contact;
    } else {
      items.insert(0, contact);
    }
    await prefs.setString(_storageKey, jsonEncode(items.map((c) => c.toJson()).toList()));
  }

  Future<void> delete(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getAll();
    items.removeWhere((c) => c.id == id);
    await prefs.setString(_storageKey, jsonEncode(items.map((c) => c.toJson()).toList()));
  }
}
