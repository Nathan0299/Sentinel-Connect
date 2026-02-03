import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

/// Minimal BLE data sender used by the root app.
class BluetoothTransferService {
  BluetoothCharacteristic? _characteristic;

  /// Discover a writable/readable characteristic on the connected device.
  Future<void> discoverTransferCharacteristic(BluetoothDevice device) async {
    final services = await device.discoverServices();
    for (final service in services) {
      for (final char in service.characteristics) {
        if (char.properties.write && char.properties.read) {
          _characteristic = char;
          return;
        }
      }
    }
    throw Exception('No valid characteristic found for transfer');
  }

  /// Send a JSON-encoded payload to the characteristic.
  Future<void> sendData(Map<String, dynamic> data) async {
    if (_characteristic == null) throw Exception('Not ready for transfer');
    final bytes = Uint8List.fromList(utf8.encode(jsonEncode(data)));
    await _characteristic!.write(bytes, withoutResponse: false);
  }
}
