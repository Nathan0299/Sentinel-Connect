import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:frontend/models/bluetooth_device_model.dart';

class BluetoothService {
  final bool mockMode;

  BluetoothService({this.mockMode = true});

  /// Start scanning for Bluetooth devices
  Future<void> startScan() async {
    if (mockMode) {
      // In mock mode, we don’t actually scan; handled in UI
      return;
    }

    // Ensure scanning is stopped before starting a new one
    await FlutterBluePlus.stopScan();

    // Start scan for 5 seconds
    await FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));
  }

  /// Stop scanning
  Future<void> stopScan() async {
    if (!mockMode) {
      await FlutterBluePlus.stopScan();
    }
  }

  /// Get continuous stream of scan results
  Stream<List<BluetoothDeviceModel>> getScanResults() {
    if (mockMode) {
      // Simulated mock data
      final mockDevices = [
        BluetoothDeviceModel(name: "Mock Device A", id: "00:11:22:33:AA:BB", rssi: -45),
        BluetoothDeviceModel(name: "Mock Device B", id: "00:11:22:33:CC:DD", rssi: -65),
        BluetoothDeviceModel(name: "Mock Device C", id: "00:11:22:33:EE:FF", rssi: -80),
      ];

      return Stream.value(mockDevices);
    }

    // Convert FlutterBluePlus results into our custom model
    return FlutterBluePlus.scanResults.map((results) {
      return results.map((r) {
        return BluetoothDeviceModel(
          name: r.device.platformName.isNotEmpty
              ? r.device.platformName
              : 'Unknown Device',
          id: r.device.remoteId.str,
          rssi: r.rssi,
        );
      }).toList();
    });
  }
}
