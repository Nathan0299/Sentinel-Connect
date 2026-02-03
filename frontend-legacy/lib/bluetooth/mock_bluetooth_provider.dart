// frontend/lib/bluetooth/mock_bluetooth_provider.dart
import 'dart:async';
import 'package:frontend/models/bluetooth_device_model.dart';
import 'package:frontend/bluetooth/bluetooth_provider.dart';

/// Mock implementation for testing UI without real Bluetooth hardware
class MockBluetoothProvider implements BluetoothProvider {
  final _controller = StreamController<List<BluetoothDeviceModel>>.broadcast();
  Timer? _timer;
  bool _scanning = false;

  @override
  Stream<List<BluetoothDeviceModel>> get discoveredDevicesStream => _controller.stream;

  @override
  Future<void> startScan({Duration timeout = const Duration(seconds: 10)}) async {
    if (_scanning) return;
    _scanning = true;

    // Simulate discovery of devices over time
    final fakeDevices = [
      BluetoothDeviceModel(id: 'A1:B2:C3:D4:E5', name: 'Mock Speaker', rssi: -45),
      BluetoothDeviceModel(id: 'B7:C8:D9:E0:F1', name: 'Mock Headset', rssi: -60),
      BluetoothDeviceModel(id: '11:22:33:44:55', name: 'Unknown Device', rssi: -70),
    ];

    _controller.add([]); // clear list initially

    int index = 0;
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (index < fakeDevices.length) {
        _controller.add(fakeDevices.sublist(0, index + 1));
        index++;
      }
    });

    // Stop scanning automatically after timeout
    await Future.delayed(timeout);
    await stopScan();
  }

  @override
  Future<void> stopScan() async {
    _timer?.cancel();
    _timer = null;
    _scanning = false;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.close();
  }
}
