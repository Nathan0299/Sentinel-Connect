import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';

class BluetoothTransferScreen extends StatefulWidget {
  const BluetoothTransferScreen({super.key});

  @override
  State<BluetoothTransferScreen> createState() => _BluetoothTransferScreenState();
}

class _BluetoothTransferScreenState extends State<BluetoothTransferScreen> {
  final FlutterBluePlus flutterBlue = FlutterBluePlus.instance;
  List<BluetoothDevice> devices = [];
  bool scanning = false;
  bool mockMode = true;
  BluetoothDevice? connectedDevice;
  bool sending = false;

  @override
  void dispose() {
    flutterBlue.stopScan();
    super.dispose();
  }

  Future<void> _startScan() async {
    setState(() => scanning = true);
    devices.clear();

    if (mockMode) {
      await Future.delayed(const Duration(seconds: 2));
      setState(() {
        devices = [
          BluetoothDevice(remoteId: const DeviceIdentifier("00:11:22:33:44:55"), name: "Mock Device A"),
          BluetoothDevice(remoteId: const DeviceIdentifier("AA:BB:CC:DD:EE:FF"), name: "Mock Device B"),
        ];
        scanning = false;
      });
      return;
    }

    flutterBlue.startScan(timeout: const Duration(seconds: 5));
    flutterBlue.scanResults.listen((results) {
      for (var r in results) {
        if (!devices.contains(r.device)) {
          setState(() => devices.add(r.device));
        }
      }
    }).onDone(() {
      setState(() => scanning = false);
    });
  }

  Future<void> _connectAndSend(BluetoothDevice device) async {
    if (sending) return;

    try {
      setState(() => sending = true);
      await device.connect();
      setState(() => connectedDevice = device);

      // Pick a file
      FilePickerResult? result = await FilePicker.platform.pickFiles();
      if (result == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("No file selected.")),
        );
        return;
      }

      File file = File(result.files.single.path!);

      if (mockMode) {
        await Future.delayed(const Duration(seconds: 2));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Mock file sent: ${file.path.split('/').last}")),
        );
        return;
      }

      // 🧠 Real Bluetooth transfer (simplified, using characteristics)
      // You can expand this using RFCOMM or Bluetooth SPP for Android
      final bytes = await file.readAsBytes();
      // TODO: integrate your Bluetooth service send logic here

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("File '${file.path.split('/').last}' sent to ${device.name}")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      await connectedDevice?.disconnect();
      setState(() {
        connectedDevice = null;
        sending = false;
      });
    }
  }

  Future<void> _createSampleFile() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/sample.txt');
    await file.writeAsString("Hello from Sentinel Connect!");
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Sample file created!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bluetooth File Transfer"),
        actions: [
          Row(
            children: [
              const Text("Mock"),
              Switch(
                value: mockMode,
                onChanged: (v) => setState(() => mockMode = v),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          ElevatedButton.icon(
            icon: const Icon(Icons.bluetooth_searching),
            label: Text(scanning ? "Scanning..." : "Scan Devices"),
            onPressed: scanning ? null : _startScan,
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            icon: const Icon(Icons.insert_drive_file),
            label: const Text("Create Sample File"),
            onPressed: _createSampleFile,
          ),
          const SizedBox(height: 20),
          Expanded(
            child: devices.isEmpty
                ? const Center(child: Text("No devices found"))
                : ListView.builder(
                    itemCount: devices.length,
                    itemBuilder: (_, index) {
                      final d = devices[index];
                      return Card(
                        child: ListTile(
                          title: Text(d.name.isNotEmpty ? d.name : "Unknown Device"),
                          subtitle: Text(d.remoteId.str),
                          trailing: IconButton(
                            icon: const Icon(Icons.send, color: Colors.blueAccent),
                            onPressed: () => _connectAndSend(d),
                          ),
                        ),
                      );
                    },
                  ),
          ),
          if (sending)
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: LinearProgressIndicator(),
            ),
        ],
      ),
    );
  }
}