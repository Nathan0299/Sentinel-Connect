// frontend/lib/models/contact_model.dart

import 'package:hive/hive.dart';

part 'contact_model.g.dart'; // 👈 required for Hive code generation

@HiveType(typeId: 33) // 👈 make sure this matches what your app stored earlier
class Contact extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String phone;

  @HiveField(2)
  final String? email; // optional extra field

  @HiveField(3)
  final String? address;

  Contact({
    required this.name,
    required this.phone,
    this.email,
    this.address,
  });

  // Optional: convenience method for easier debugging or JSON use
  Map<String, dynamic> toMap() => {
        'name': name,
        'phone': phone,
        'email': email,
        'address': address,
      };

  factory Contact.fromMap(Map<String, dynamic> map) => Contact(
        name: map['name'] ?? '',
        phone: map['phone'] ?? '',
        email: map['email'],
        address: map['address'],
      );

  @override
  String toString() => 'Contact(name: $name, phone: $phone, email: $email)';
}
