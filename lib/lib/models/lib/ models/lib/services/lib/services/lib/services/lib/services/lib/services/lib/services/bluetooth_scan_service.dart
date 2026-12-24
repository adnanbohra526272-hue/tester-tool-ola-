import 'dart:async';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BluetoothScanService {
  StreamController<List<ScanResult>> _scanResultsController =
      StreamController<List<ScanResult>>.broadcast();

  Stream<List<ScanResult>> get scanResults => _scanResultsController.stream;

  Future<void> startScanning() async {
    try {
      await FlutterBluePlus.turnOn();
      FlutterBluePlus.onScanResults.listen((results) {
        _scanResultsController.add(results);
      });
      await FlutterBluePlus.startScan(timeout: Duration(seconds: 5));
    } catch (e) {
      print('Scan error: $e');
    }
  }

  Future<void> stopScanning() async {
    await FlutterBluePlus.stopScan();
  }
}
