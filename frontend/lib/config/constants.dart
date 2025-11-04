// frontend/lib/config/constants.dart
import 'package:flutter/material.dart';

class AppColors {
  static const MaterialColor primary = Colors.blue;
  static const Color accent = Color(0xFF03A9F4);
  static const Color success = Color(0xFF2E7D32);
}

class HiveBoxes {
  static const String contacts = 'contactsBox';
  static const String files = 'filesBox';
}

class Routes {
  static const String home = '/';
  static const String qrGenerator = '/qr-generator';
  static const String qrScanner = '/qr-scanner';
  static const String savedContacts = '/saved-contacts';
  static const String bluetooth = '/bluetooth';
  static const String bluetoothTransfer = '/bluetooth-transfer';
  static const String encryptionTest = '/encrypt';
}
