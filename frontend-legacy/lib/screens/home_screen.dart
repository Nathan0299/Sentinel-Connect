// frontend/lib/screens/home_screen.dart
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // single button appearance used for all actions (color overridden per-button)
    ButtonStyle baseButtonStyle(Color bg) => ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(62), // full width, comfortable tap target
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 6,
          shadowColor: Colors.black26,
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
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          // Constrain content width so on wide screens buttons remain centered and not super-wide.
          final maxWidth = constraints.maxWidth > 600 ? 520.0 : constraints.maxWidth * 0.92;

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 36.0, horizontal: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 12),
                      const Icon(Icons.shield_outlined, size: 80, color: Colors.blueAccent),
                      const SizedBox(height: 16),
                      Text(
                        'Welcome to Sentinel Connect',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 36),

                      // Generate QR
                      ElevatedButton.icon(
                        icon: const Icon(Icons.qr_code_2, size: 22),
                        label: const Text('Generate QR Code'),
                        style: baseButtonStyle(Colors.blueAccent),
                        onPressed: () => Navigator.pushNamed(context, '/qr-generator'),
                      ),
                      const SizedBox(height: 18),

                      // Scan QR
                      ElevatedButton.icon(
                        icon: const Icon(Icons.qr_code_scanner, size: 22),
                        label: const Text('Scan QR Code'),
                        style: baseButtonStyle(Colors.deepPurple),
                        onPressed: () => Navigator.pushNamed(context, '/qr-scanner'),
                      ),
                      const SizedBox(height: 18),

                      // Bluetooth File Transfer
                      ElevatedButton.icon(
                        icon: const Icon(Icons.bluetooth, size: 22),
                        label: const Text('Bluetooth File Transfer'),
                        style: baseButtonStyle(Colors.indigo),
                        onPressed: () => Navigator.pushNamed(context, '/bluetooth-transfer'),
                      ),
                      const SizedBox(height: 18),

                      // Saved Contacts
                      ElevatedButton.icon(
                        icon: const Icon(Icons.contacts, size: 22),
                        label: const Text('Saved Contacts'),
                        style: baseButtonStyle(Colors.green),
                        onPressed: () => Navigator.pushNamed(context, '/saved-contacts'),
                      ),
                      const SizedBox(height: 18),

                      // File Transfer / Discovery
                      ElevatedButton.icon(
                        icon: const Icon(Icons.file_present, size: 22),
                        label: const Text('File Transfer'),
                        style: baseButtonStyle(Colors.teal),
                        onPressed: () => Navigator.pushNamed(context, '/bluetooth-discovery'),
                      ),

                      const SizedBox(height: 36),
                      // small footer/help text
                      Text(
                        'Tap a feature to start. All actions work offline where possible.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

