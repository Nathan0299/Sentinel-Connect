import 'package:flutter/material.dart';
import 'screens/bluetooth_screen.dart';
import 'screens/qr_generator_screen.dart';
import 'screens/qr_scanner_screen.dart';

/// Centralized route map for the root app.
final Map<String, WidgetBuilder> appRoutes = {
  '/qr-generator': (_) => const QRGeneratorScreen(),
  QRScannerScreen.routeName: (_) => const QRScannerScreen(),
  '/bluetooth': (_) => const BluetoothScreen(),
};
