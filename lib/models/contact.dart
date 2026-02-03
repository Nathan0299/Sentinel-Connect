import 'dart:convert';

class Contact {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String note;
  final DateTime createdAt;

  Contact({
    required this.id,
    required this.name,
    this.phone = '',
    this.email = '',
    this.note = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Contact.fromJson(Map<String, dynamic> json) => Contact(
        id: json['id']?.toString() ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: json['name'] ?? '',
        phone: json['phone'] ?? '',
        email: json['email'] ?? '',
        note: json['note'] ?? '',
        createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'email': email,
        'note': note,
        'createdAt': createdAt.toIso8601String(),
      };

  static Contact fromRawString(String raw) {
    return Contact(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: raw.length > 40 ? raw.substring(0, 40) : raw,
      note: raw,
    );
  }

  @override
  String toString() => jsonEncode(toJson());
}