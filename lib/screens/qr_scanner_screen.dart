// lib/screens/qr_scanner_screen.dart
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import '../utils/qr_parser.dart';
import '../models/contact.dart';
import '../sentinel_connect/contact_repository.dart';

class QRScannerScreen extends StatefulWidget {
  static const routeName = '/qr_scanner';
  const QRScannerScreen({Key? key}) : super(key: key);

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  bool flashOn = false;
  bool frontCamera = false;
  bool isProcessing = false;

  // For hot reload
  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller?.pauseCamera();
    }
    controller?.resumeCamera();
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) async {
      if (isProcessing) return;
      isProcessing = true;
      final raw = scanData.code ?? '';
      await controller.pauseCamera();
      final contact = parseContactFromQR(raw);
      await _showContactPreview(contact);
      isProcessing = false;
    });
  }

  Future<void> _showContactPreview(Contact contact) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ContactPreviewSheet(contact: contact),
    );
    if (saved == true) {
      // after saving, return to previous screen
      if (Navigator.of(context).canPop()) Navigator.of(context).pop(true);
    } else {
      await controller?.resumeCamera();
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan QR'),
        actions: [
          IconButton(
            icon: Icon(flashOn ? Icons.flash_on : Icons.flash_off),
            onPressed: () async {
              await controller?.toggleFlash();
              final isOn = await controller?.getFlashStatus();
              setState(() => flashOn = isOn ?? false);
            },
          ),
          IconButton(
            icon: const Icon(Icons.cameraswitch),
            onPressed: () async {
              await controller?.flipCamera();
              setState(() => frontCamera = !frontCamera);
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          QRView(
            key: qrKey,
            onQRViewCreated: _onQRViewCreated,
            overlay: QrScannerOverlayShape(
              borderColor: Theme.of(context).colorScheme.secondary,
              borderRadius: 8,
              borderLength: 30,
              borderWidth: 6,
              cutOutSize: MediaQuery.of(context).size.width * 0.7,
            ),
          ),
          Positioned(
            bottom: 24,
            left: 24,
            right: 24,
            child: Card(
              color: Colors.black45,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  'Point camera at a QR code. Flash and flip camera available.',
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: kDebugMode
          ? FloatingActionButton.extended(
              label: const Text('Simulate'),
              icon: const Icon(Icons.bug_report),
              onPressed: () async {
                // sample QR payload for debug
                final sample = '{"name":"Test User","phone":"+233501234567","email":"test@example.com"}';
                final contact = parseContactFromQR(sample);
                await controller?.pauseCamera();
                await _showContactPreview(contact);
              },
            )
          : null,
    );
  }
}

class ContactPreviewSheet extends StatefulWidget {
  final Contact contact;
  const ContactPreviewSheet({Key? key, required this.contact}) : super(key: key);

  @override
  State<ContactPreviewSheet> createState() => _ContactPreviewSheetState();
}

class _ContactPreviewSheetState extends State<ContactPreviewSheet> {
  bool saving = false;
  late Contact contact;

  @override
  void initState() {
    super.initState();
    contact = widget.contact;
  }

  Future<void> _saveAndClose() async {
    setState(() => saving = true);
    final toSave = Contact(
      id: contact.id,
      name: contact.name,
      phone: contact.phone,
      email: contact.email,
      note: contact.note,
      createdAt: contact.createdAt,
    );
    await ContactRepository.instance.save(toSave);
    if (mounted) {
      setState(() => saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Contact saved')),
      );
      Navigator.of(context).pop(true); // indicate saved
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: MediaQuery.of(context).viewInsets.add(const EdgeInsets.all(16)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Preview contact', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            ListTile(
              leading: CircleAvatar(child: Text(contact.name.isNotEmpty ? contact.name[0] : '?')),
              title: Text(contact.name.isNotEmpty ? contact.name : 'No name'),
              subtitle: Text(contact.phone.isNotEmpty ? contact.phone : contact.email.isNotEmpty ? contact.email : contact.note),
            ),
            if (contact.email.isNotEmpty) Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [const Icon(Icons.email), const SizedBox(width: 8), Text(contact.email)],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: saving ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.save),
                    label: Text(saving ? 'Saving...' : 'Save Contact'),
                    onPressed: saving ? null : _saveAndClose,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    child: const Text('Cancel / Scan again'),
                    onPressed: saving ? null : () => Navigator.of(context).pop(false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
