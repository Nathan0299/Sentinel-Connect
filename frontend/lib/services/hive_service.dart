// frontend/lib/services/hive_service.dart
import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String _boxName = 'contactsBox';

  static Future<void> initHive() async {
    await Hive.initFlutter();

    // Remove old adapter-based data if any (fixes typeId errors)
    if (await Hive.boxExists(_boxName)) {
      await Hive.deleteBoxFromDisk(_boxName);
    }

    await Hive.openBox(_boxName);
  }

  static Future<Box> openBox() async {
    if (!Hive.isBoxOpen(_boxName)) {
      await Hive.openBox(_boxName);
    }
    return Hive.box(_boxName);
  }

  static Future<void> addContact(Map<String, dynamic> contact) async {
    final box = await openBox();
    await box.add(contact);
  }

  static List<Map<String, dynamic>> getAllContacts() {
    final box = Hive.box(_boxName);
    return box.values.map((e) => Map<String, dynamic>.from(e)).toList();
  }

  static Future<void> deleteContact(int index) async {
    final box = await openBox();
    await box.deleteAt(index);
  }

  static Future<void> updateContact(int index, Map<String, dynamic> contact) async {
    final box = await openBox();
    await box.putAt(index, contact);
  }
}
