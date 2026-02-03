// frontend/lib/screens/bluetooth_discovery_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:frontend/bluetooth/bluetooth_provider.dart';
import 'package:frontend/bluetooth/mock_bluetooth_provider.dart';
import 'package:frontend/models/bluetooth_device_model.dart';

class BluetoothDiscoveryScreen extends StatefulWidget {
  const BluetoothDiscoveryScreen({super.key});

  @override
  State<BluetoothDiscoveryScreen> createState() => _BluetoothDiscoveryScreenState();
}

class _BluetoothDiscoveryScreenState extends State<BluetoothDiscoveryScreen> {
  late final BluetoothProvider _provider;
  StreamSubscription<List<BluetoothDeviceModel>>? _subscription;

  List<BluetoothDeviceModel> _devices = [];
  bool _isScanning = false;

  @override
  void initState() {
    super.initState();

    // Using the mock provider for now. Replace with real provider later.
    _provider = MockBluetoothProvider();

    _subscription = _provider.discoveredDevicesStream.listen(
      (list) {
        if (mounted) {
          setState(() => _devices = list);
        }
      },
      onError: (error) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Bluetooth error: $error')),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _provider.dispose();
    super.dispose();
  }

  Future<void> _startScan() async {
    setState(() {
      _isScanning = true;
      _devices = [];
    });

    try {
      await _provider.startScan(timeout: const Duration(seconds: 10));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Scan failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isScanning = false);
    }
  }

  Future<void> _stopScan() async {
    try {
      await _provider.stopScan();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to stop scan: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isScanning = false);
    }
  }

  Widget _buildDeviceTile(BluetoothDeviceModel device) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.bluetooth, color: Colors.blue),
        title: Text(device.name.isNotEmpty ? device.name : 'Unknown Device'),
        subtitle: Text('ID: ${device.id}\nRSSI: ${device.rssi ?? 'N/A'} dBm'),
        isThreeLine: true,
        trailing: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Selected ${device.name} — ready for transfer.')),
            );
          },
          child: const Text('Select'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bluetooth Discovery')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: _isScanning ? null : _startScan,
                  child: Text(_isScanning ? 'Scanning...' : 'Start Scan'),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: _isScanning ? _stopScan : null,
                  child: const Text('Stop'),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Currently in Mock Mode.')),
                    );
                  },
                  icon: const Icon(Icons.settings_remote),
                ),
              ],
            ),
          ),
          Expanded(
            child: _devices.isEmpty
                ? Center(
                    child: Text(
                      _isScanning ? 'Scanning for devices...' : 'No devices found.',
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: _devices.length,
                    itemBuilder: (context, i) => _buildDeviceTile(_devices[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

