// lib/models/contact.dart
import 'package:hive/hive.dart';

part 'contact.g.dart'; // This file will be auto-generated

@HiveType(typeId: 0)
class Contact extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String company;

  @HiveField(2)
  String position;

  @HiveField(3)
  String phone;

  @HiveField(4)
  String email;

  Contact({
    required this.name,
    required this.company,
    required this.position,
    required this.phone,
    required this.email,
  });

  // Convert from Map
  factory Contact.fromMap(Map<String, dynamic> map) {
    return Contact(
      name: map['name'] ?? '',
      company: map['company'] ?? '',
      position: map['position'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
    );
  }

  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'company': company,
      'position': position,
      'phone': phone,
      'email': email,
    };
  }

  Object? toJson() {
    return null;
  }
}
