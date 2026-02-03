import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../services/bluetooth_transfer_service.dart';
import '../widgets/transfer_progress_dialog.dart';

class TransferScreen extends StatefulWidget {
  final BluetoothDevice device;
  final Map<String, dynamic> contactData;
  const TransferScreen({super.key, required this.device, required this.contactData});

  @override
  State<TransferScreen> createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  final BluetoothTransferService _transferService = BluetoothTransferService();
  bool _isSending = false;
  String _status = "Waiting to connect...";

  @override
  void initState() {
    super.initState();
    _startTransfer();
  }

  Future<void> _startTransfer() async {
    try {
      setState(() => _status = "Connecting...");
      await widget.device.connect();
      await _transferService.discoverTransferCharacteristic(widget.device);
      setState(() => _status = "Sending...");
      setState(() => _isSending = true);
      await _transferService.sendData(widget.contactData);
      setState(() {
        _status = "Transfer complete!";
        _isSending = false;
      });
    } catch (e) {
      setState(() => _status = "Failed: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("File Transfer")),
      body: Center(
        child: _isSending
            ? TransferProgressDialog(status: _status)
            : Text(_status, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
