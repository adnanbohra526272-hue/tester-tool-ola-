import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/can_transport_service.dart';
import 'services/obd_decoder.dart';
import 'services/dtc_manager.dart';
import 'services/storage_service.dart';
import 'services/dwin_service.dart';
import 'services/bluetooth_scan_service.dart';
import 'screens/home_screen.dart';
import 'screens/diagnostics_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  runApp(const OlaObdApp());
}

class OlaObdApp extends StatelessWidget {
  const OlaObdApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => CanTransportService()),
        Provider(create: (_) => ObdDecoder()),
        Provider(create: (_) => DtcManager()),
        Provider(create: (_) => DwinService()),
        Provider(create: (_) => BluetoothScanService()),
      ],
      child: MaterialApp(
        title: 'Ola S1 Pro ESP32 OBD',
        theme: ThemeData(
          brightness: Brightness.dark,
          primarySwatch: Colors.teal,
          scaffoldBackgroundColor: Colors.black,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const HomeScreen(),
          '/diagnostics': (context) => const DiagnosticsScreen(),
        },
      ),
    );
  }
}
