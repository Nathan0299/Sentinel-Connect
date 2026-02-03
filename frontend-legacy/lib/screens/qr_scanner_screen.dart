import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:frontend/services/hive_service.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  bool _scanned = false;
  final MobileScannerController _scannerController = MobileScannerController();

  Future<void> _handleScan(String? data) async {
    if (_scanned || data == null || data.isEmpty) return;
    _scanned = true;

    try {
      final decoded = jsonDecode(data);
      if (decoded is Map<String, dynamic> &&
          decoded.containsKey('name') &&
          decoded.containsKey('email') &&
          decoded.containsKey('phone')) {
        await HiveService.addContact(decoded);

        if (!mounted) return; // ✅ safety check

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Contact saved: ${decoded['name']}'),
            backgroundColor: Colors.green,
          ),
        );

        await Future.delayed(const Duration(milliseconds: 800));
        if (!mounted) return;
        Navigator.pop(context);
      } else {
        throw const FormatException('Invalid QR structure');
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Invalid QR data. Please scan a valid contact QR.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      _scanned = false; // allow retry
    }
  }

  @override
  void dispose() {
    _scannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Contact QR'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          MobileScanner(
            controller: _scannerController,
            onDetect: (capture) {
              final barcode = capture.barcodes.first.rawValue;
              _handleScan(barcode);
            },
          ),
          Positioned(
            bottom: 40,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Align QR code within the frame',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

