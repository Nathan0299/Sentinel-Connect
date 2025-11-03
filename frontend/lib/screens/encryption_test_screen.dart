import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../utils/encryption_utils.dart';

class EncryptionTestScreen extends StatefulWidget {
  const EncryptionTestScreen({super.key});

  @override
  State<EncryptionTestScreen> createState() => _EncryptionTestScreenState();
}

class _EncryptionTestScreenState extends State<EncryptionTestScreen> {
  String status = 'Idle';
  List<String> files = [];

  Future<void> _encryptFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      setState(() => status = 'Encrypting...');
      final encryptedFile = await EncryptionUtils.encryptFile(file);
      setState(() => status = 'Encrypted → ${encryptedFile.path}');
      _refreshFiles();
    }
  }

  Future<void> _decryptFile() async {
    final result = await FilePicker.platform.pickFiles();
    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      setState(() => status = 'Decrypting...');
      final decryptedFile = await EncryptionUtils.decryptFile(file);
      setState(() => status = 'Decrypted → ${decryptedFile.path}');
      _refreshFiles();
    }
  }

  Future<void> _refreshFiles() async {
    final list = await EncryptionUtils.listAppFiles();
    setState(() => files = list);
  }

  @override
  void initState() {
    super.initState();
    _refreshFiles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Encryption Debug Mode')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(status, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _encryptFile, child: const Text('Encrypt File')),
            ElevatedButton(onPressed: _decryptFile, child: const Text('Decrypt File')),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: files.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    dense: true,
                    leading: const Icon(Icons.insert_drive_file),
                    title: Text(files[index].split('/').last),
                    subtitle: Text(files[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
