import 'package:flutter/material.dart';

class QRGeneratorScreen extends StatelessWidget {
  const QRGeneratorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QR Generator')),
      body: const Center(
        child: Text('QR Generator Screen'),
      ),
    );
  }
}
