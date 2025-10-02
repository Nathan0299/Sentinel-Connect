import 'package:flutter/material.dart';

class ContactExchangeScreen extends StatelessWidget {
  const ContactExchangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Exchange"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Section 1: My QR
            const Text(
              "My QR Code",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              width: 200,
              height: 200,
              color: Colors.grey[300], // Placeholder for QR
              child: const Center(child: Text("QR Code Placeholder")),
            ),

            const SizedBox(height: 32),

            // Section 2: Scan
            const Text(
              "Scan a QR Code",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                // TODO: integrate camera scanner
              },
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text("Scan Contact QR"),
            ),
          ],
        ),
      ),
    );
  }
}
