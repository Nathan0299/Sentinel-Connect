import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final buttonStyle = ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 3,
      foregroundColor: Colors.white,
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sentinel Connect'),
        centerTitle: true,
        elevation: 1,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ListView(
          children: [
            const SizedBox(height: 40),
            const Center(
              child: Icon(Icons.shield_outlined, size: 80, color: Colors.blueAccent),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'Welcome to Sentinel Connect',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 40),

            // 🔹 QR Generator
            ElevatedButton.icon(
              icon: const Icon(Icons.qr_code_2, size: 24),
              label: const Text('Generate QR Code'),
              style: buttonStyle.copyWith(backgroundColor: const WidgetStatePropertyAll(Colors.blueAccent)),
              onPressed: () => Navigator.pushNamed(context, '/qr-generator'),
            ),
            const SizedBox(height: 20),

            // 🔹 QR Scanner
            ElevatedButton.icon(
              icon: const Icon(Icons.qr_code_scanner, size: 24),
              label: const Text('Scan QR Code'),
              style: buttonStyle.copyWith(backgroundColor: const WidgetStatePropertyAll(Colors.deepPurple)),
              onPressed: () => Navigator.pushNamed(context, '/qr-scanner'),
            ),
            const SizedBox(height: 20),

            // 🔹 Bluetooth File Transfer
            ElevatedButton.icon(
              icon: const Icon(Icons.bluetooth, size: 24),
              label: const Text('Bluetooth File Transfer'),
              style: buttonStyle.copyWith(backgroundColor: const WidgetStatePropertyAll(Colors.indigo)),
              onPressed: () => Navigator.pushNamed(context, '/bluetooth-transfer'),
            ),
            const SizedBox(height: 20),

            // 🔹 Saved Contacts
            ElevatedButton.icon(
              icon: const Icon(Icons.contacts, size: 24),
              label: const Text('Saved Contacts'),
              style: buttonStyle.copyWith(backgroundColor: const WidgetStatePropertyAll(Colors.green)),
              onPressed: () => Navigator.pushNamed(context, '/saved-contacts'),
            ),
            const SizedBox(height: 20),
            // 🔹 File Transfer
            ElevatedButton.icon(
                icon: const Icon(Icons.bluetooth),
                label: const Text('File Transfer'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () => Navigator.pushNamed(context, '/bluetooth-discovery'),
              ),
          ],
        ),
      ),
    );
  }
}