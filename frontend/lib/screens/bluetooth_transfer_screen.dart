import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class BluetoothTransferScreen extends StatefulWidget {
  const BluetoothTransferScreen({super.key});

  @override
  State<BluetoothTransferScreen> createState() =>
      _BluetoothTransferScreenState();
}

class _BluetoothTransferScreenState extends State<BluetoothTransferScreen> {
  final FlutterBluePlus flutterBlue = FlutterBluePlus();
  List<ScanResult> scanResults = [];
  bool isScanning = false;

  @override
  void initState() {
    super.initState();
    _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    await Permission.bluetoothScan.request();
    await Permission.bluetoothConnect.request();
    await Permission.locationWhenInUse.request();
  }

  Future<void> _startScan() async {
    if (isScanning) return;

    setState(() => isScanning = true);

    await FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));
    FlutterBluePlus.scanResults.listen((results) {
      if (mounted) {
        setState(() {
          scanResults = results;
        });
      }
    }).onError((error) {
      debugPrint("Scan error: $error");
    });

    await Future.delayed(const Duration(seconds: 5));
    await FlutterBluePlus.stopScan();

    if (mounted) {
      setState(() => isScanning = false);
    }
  }

  Future<void> _connectAndTransfer(BluetoothDevice device) async {
    try {
      await device.connect(timeout: const Duration(seconds: 10));
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Connected to ${device.platformName}')),
      );

      // Example transfer: simulate sending bytes
      final Uint8List dummyBytes =
          Uint8List.fromList('SentinelConnectTestData'.codeUnits);
      debugPrint('Sending ${dummyBytes.length} bytes...');
      await Future.delayed(const Duration(seconds: 1));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Transfer complete!')),
        );
      }

      await device.disconnect();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  void dispose() {
    FlutterBluePlus.stopScan();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bluetooth Transfer'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: _startScan,
              icon: const Icon(Icons.bluetooth_searching),
              label: Text(isScanning ? 'Scanning...' : 'Start Scan'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: scanResults.length,
                itemBuilder: (context, index) {
                  final result = scanResults[index];
                  final device = result.device;

                  return ListTile(
                    leading: const Icon(Icons.bluetooth),
                    title: Text(device.platformName.isNotEmpty
                        ? device.platformName
                        : "Unknown Device"),
                    subtitle: Text(device.remoteId.str),
                    trailing: ElevatedButton(
                      onPressed: () => _connectAndTransfer(device),
                      child: const Text('Send'),
                    ),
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
