

import 'package:flutter/material.dart';
import 'services/hive_service.dart';
import 'screens/home_screen.dart';
import 'screens/qr_generator_screen.dart';
import 'screens/contact_list_screen.dart';
import 'screens/encryption_test_screen.dart';
import 'screens/bluetooth_discovery_screen.dart';
import 'screens/add_contact_screen.dart';
//import 'screens/bluetooth_transfer_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.initHive(); // ✅ ensure Hive box is opened
  runApp(const SentinelConnect());
}

class SentinelConnect extends StatelessWidget {
  const SentinelConnect({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sentinel Connect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/qr-generator': (context) => const QRGeneratorScreen(),
        '/saved-contacts': (context) => const ContactListScreen(),
        '/encrypt': (context) => const EncryptionTestScreen(),
        '/bluetooth': (context) => const BluetoothDiscoveryScreen(),
        '/add-contact': (context) => const AddContactScreen(),
        //'bluetooth-transfer': (context) {
         // final args = ModalRoute.of(context)!.settings.arguments;
         // return BluetoothTransferScreen(deviceArg: args);
        //},
        //'/bluetooth-transfer': (context) => const BluetoothTransferScreen(),
        //'qr-scanner': (context) => const QRScannerScreen(),
      },
    );
  }
}
