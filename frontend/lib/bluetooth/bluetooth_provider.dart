// frontend/lib/bluetooth/bluetooth_provider.dart
import 'dart:async';
import 'package:frontend/models/bluetooth_device_model.dart';

/// Abstract interface for Bluetooth management.
/// You can later swap this with a real provider using `flutter_blue_plus`.
abstract class BluetoothProvider {
  /// Stream of discovered Bluetooth devices
  Stream<List<BluetoothDeviceModel>> get discoveredDevicesStream;

  /// Start scanning for nearby devices
  Future<void> startScan({Duration timeout = const Duration(seconds: 10)});

  /// Stop the ongoing scan
  Future<void> stopScan();

  /// Dispose any active resources
  void dispose();
}
