// frontend/lib/screens/bluetooth_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';

// Prefix to avoid collision with FlutterBluePlus or any other BluetoothService import
import 'package:frontend/bluetooth/bluetooth_service.dart' as local_bt;
import 'package:frontend/models/bluetooth_device_model.dart';

class BluetoothDiscoveryScreen extends StatefulWidget {
  const BluetoothDiscoveryScreen({super.key});

  @override
  State<BluetoothDiscoveryScreen> createState() =>
      _BluetoothDiscoveryScreenState();
}

class _BluetoothDiscoveryScreenState extends State<BluetoothDiscoveryScreen> {
  late local_bt.BluetoothService _bluetoothService;
  StreamSubscription<List<BluetoothDeviceModel>>? _scanSub;

  bool _mockMode = true;
  bool _isScanning = false;
  List<BluetoothDeviceModel> _devices = [];

  @override
  void initState() {
    super.initState();
    _createService();
  }

  @override
  void dispose() {
    _cancelScanSubscription();
    _bluetoothService.stopScan();
    super.dispose();
  }

  void _createService() {
    _bluetoothService = local_bt.BluetoothService(mockMode: _mockMode);
  }

  void _cancelScanSubscription() async {
    await _scanSub?.cancel();
    _scanSub = null;
  }

  void _toggleMockMode(bool value) async {
    await _bluetoothService.stopScan();
    _cancelScanSubscription();

    setState(() {
      _mockMode = value;
      _devices = [];
      _isScanning = false;
    });

    _createService();
  }

  Future<void> _startDiscovery() async {
    _cancelScanSubscription();

    setState(() {
      _isScanning = true;
      _devices = [];
    });

    await _bluetoothService.startScan();

    _scanSub = _bluetoothService.getScanResults().listen((results) {
      if (!mounted) return;
      setState(() {
        _devices = results;
      });
    }, onError: (err) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Scan error: $err')));
    }, onDone: () {
      if (!mounted) return;
      setState(() => _isScanning = false);
    });
  }

  Future<void> _stopDiscovery() async {
    await _bluetoothService.stopScan();
    _cancelScanSubscription();
    if (mounted) setState(() => _isScanning = false);
  }

  Widget _buildSignalBars(int strength) {
    final int bars;
    if (strength > -50) {
      bars = 4;
    } else if (strength > -60) {
      bars = 3;
    } else if (strength > -70) {
      bars = 2;
    } else {
      bars = 1;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(4, (i) {
        return Container(
          width: 4,
          height: (i + 1) * 6,
          margin: const EdgeInsets.symmetric(horizontal: 1),
          color: i < bars ? Colors.blueAccent : Colors.grey.shade300,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bluetooth Discovery')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Mock mode toggle
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Mock Mode', style: TextStyle(fontSize: 16)),
                Switch(value: _mockMode, onChanged: _toggleMockMode),
              ],
            ),
            const SizedBox(height: 12),

            // Control buttons
            Row(
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.search),
                  onPressed: _isScanning ? null : _startDiscovery,
                  label:
                      Text(_isScanning ? 'Scanning...' : 'Start Discovery'),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  icon: const Icon(Icons.stop),
                  onPressed: _isScanning ? _stopDiscovery : null,
                  label: const Text('Stop'),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Device list
            Expanded(
              child: _devices.isEmpty
                  ? Center(
                      child: Text(
                        _isScanning
                            ? 'Scanning for devices...'
                            : 'No devices found',
                        style:
                            const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _devices.length,
                      itemBuilder: (context, index) {
                        final device = _devices[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 6),
                          child: ListTile(
                            leading: const Icon(Icons.bluetooth,
                                color: Colors.blueAccent),
                            title: Text(
                              device.name.isNotEmpty
                                  ? device.name
                                  : 'Unknown Device',
                            ),
                            subtitle: Text(device.id),
                            trailing:
                                _buildSignalBars(device.rssi ?? -100),

                            // ✅ Tap device to open transfer screen
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                '/bluetooth-transfer',
                                arguments: device,
                              );
                            },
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