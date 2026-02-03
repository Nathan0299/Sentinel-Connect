import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../screens/transfer_screen.dart';

class BluetoothTile extends StatelessWidget {
  final BluetoothDevice device;
  const BluetoothTile({super.key, required this.device});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(device.name.isEmpty ? "Unknown Device" : device.name),
      subtitle: Text(device.id.id),
      trailing: ElevatedButton(
        onPressed: () {
          final contactData = {
            "name": "Nathan",
            "phone": "+233500000000",
            "email": "nathan@sentinel.app"
          };
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TransferScreen(device: device, contactData: contactData),
            ),
          );
        },
        child: const Text("Connect"),
      ),
    );
  }
}

