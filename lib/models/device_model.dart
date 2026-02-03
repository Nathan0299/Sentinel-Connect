import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class DeviceModel {
  final String name;
  final String id;
  final BluetoothDevice device;

  DeviceModel({
    required this.name,
    required this.id,
    required this.device,
  });
}

