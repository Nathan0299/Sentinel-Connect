import 'package:flutter/material.dart';
import 'screens/qr_generator_screen.dart';
import 'screens/qr_scanner_screen.dart';
import 'screens/bluetooth_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sentinel Connect',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
      routes: {
        '/qr-generator': (context) => const QRGeneratorScreen(),
        QRScannerScreen.routeName: (context) => const QRScannerScreen(),
        '/bluetooth': (context) => const BluetoothScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sentinel Connect')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.qr_code_2),
              label: const Text('Generate QR'),
              onPressed: () => Navigator.pushNamed(context, '/qr-generator'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Scan QR'),
              onPressed: () => Navigator.pushNamed(context, QRScannerScreen.routeName),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.bluetooth),
              label: const Text('Bluetooth Devices'),
              onPressed: () => Navigator.pushNamed(context, '/bluetooth'),
            ),
          ],
        ),
      ),
    );
  }
}
