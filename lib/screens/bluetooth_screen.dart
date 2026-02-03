import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../widgets/bluetooth_tile.dart';

class BluetoothScreen extends StatefulWidget {
  const BluetoothScreen({super.key});

  @override
  State<BluetoothScreen> createState() => _BluetoothScreenState();
}

class _BluetoothScreenState extends State<BluetoothScreen> {
  StreamSubscription<List<ScanResult>>? _scanSub;
  List<BluetoothDevice> _devices = [];
  bool _isScanning = false;

  void _startScan() {
    setState(() => _isScanning = true);
    FlutterBluePlus.startScan(timeout: const Duration(seconds: 4));

    _scanSub = FlutterBluePlus.scanResults.listen((results) {
      setState(() {
        _devices = results.map((r) => r.device).toList();
      });
    }, onError: (e) {
      setState(() => _isScanning = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Scan error: $e')),
      );
    }, onDone: () => setState(() => _isScanning = false));
  }

  @override
  void dispose() {
    _scanSub?.cancel();
    FlutterBluePlus.stopScan();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nearby Devices")),
      floatingActionButton: FloatingActionButton(
        onPressed: _startScan,
        child: Icon(_isScanning ? Icons.refresh : Icons.search),
      ),
      body: ListView.builder(
        itemCount: _devices.length,
        itemBuilder: (context, index) {
          final device = _devices[index];
          return BluetoothTile(device: device);
        },
      ),
    );
  }
}
