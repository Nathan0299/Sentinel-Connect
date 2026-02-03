// frontend/lib/main.dart
import 'package:flutter/material.dart';
import 'package:frontend/config/app_routes.dart';
import 'package:frontend/config/constants.dart';
import 'package:frontend/services/hive_service.dart';
import 'package:frontend/constants/theme.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.initHive(); // ensure this opens boxes and registers adapters if needed
  runApp(const SentinelConnect());
}

class SentinelConnect extends StatelessWidget {
  const SentinelConnect({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sentinel Connect',
      debugShowCheckedModeBanner: false,
      // ✅ Unified theming system
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system, // auto-switch based on device mode

      // ✅ Routing
      initialRoute: Routes.home,
      routes: appRoutes(),
    );
  }
}
