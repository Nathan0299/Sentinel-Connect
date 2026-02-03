// frontend/lib/models/bluetooth_device_model.dart
import 'package:equatable/equatable.dart';

/// Represents a single Bluetooth device discovered or connected to the app.
///
/// This model is deliberately simple — it can be extended later for:
/// - Connection state tracking
/// - Device bonding / pairing info
/// - Last seen timestamps, etc.
class BluetoothDeviceModel extends Equatable {
  /// Unique device identifier (MAC address or system ID)
  final String id;

  /// Human-readable name of the device (may be empty)
  final String name;

  /// Signal strength in dBm (can be null for mock devices)
  final int? rssi;

  /// Whether the device is currently connected (optional)
  final bool connected;

  const BluetoothDeviceModel({
    required this.id,
    required this.name,
    this.rssi,
    this.connected = false,
  });

  /// Creates a [BluetoothDeviceModel] from a map.
  factory BluetoothDeviceModel.fromMap(Map<String, dynamic> map) {
    return BluetoothDeviceModel(
      id: map['id'] ?? '',
      name: map['name'] ?? 'Unknown Device',
      rssi: map['rssi'],
      connected: map['connected'] ?? false,
    );
  }

  /// Converts this model to a map — useful for logs or persistence.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'rssi': rssi,
      'connected': connected,
    };
  }

  /// Creates a copy with modified fields.
  BluetoothDeviceModel copyWith({
    String? id,
    String? name,
    int? rssi,
    bool? connected,
  }) {
    return BluetoothDeviceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      rssi: rssi ?? this.rssi,
      connected: connected ?? this.connected,
    );
  }

  @override
  List<Object?> get props => [id, name, rssi, connected];
}
