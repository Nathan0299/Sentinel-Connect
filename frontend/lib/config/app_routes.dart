// frontend/lib/config/app_routes.dart
import 'package:flutter/material.dart';
import 'package:frontend/config/constants.dart';
import 'package:frontend/screens/home_screen.dart';
import 'package:frontend/screens/qr_generator_screen.dart';
import 'package:frontend/screens/qr_scanner_screen.dart';
import 'package:frontend/screens/saved_contacts_screen.dart';
import 'package:frontend/screens/bluetooth_discovery_screen.dart';
import 'package:frontend/screens/bluetooth_transfer_screen.dart';
import 'package:frontend/screens/encryption_test_screen.dart';

Map<String, WidgetBuilder> appRoutes() {
  return {
    Routes.home: (context) => const HomeScreen(),
    Routes.qrGenerator: (context) => const QRGeneratorScreen(),
    Routes.qrScanner: (context) => const QRScannerScreen(),
    Routes.savedContacts: (context) => const SavedContactsScreen(),
    Routes.bluetooth: (context) => const BluetoothDiscoveryScreen(),
    Routes.bluetoothTransfer: (context) => const BluetoothTransferScreen(),
    Routes.encryptionTest: (context) => const EncryptionTestScreen(),
  };
}
