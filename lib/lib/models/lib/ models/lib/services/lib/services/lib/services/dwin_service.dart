import 'dart:async';
import 'package:flutter/foundation.dart';

class DwinService extends ChangeNotifier {
  bool _isConnected = false;
  bool get isConnected => _isConnected;

  void updateDisplay(double speed, int battery, double temp) {
    // DWIN UART display packet simulation
    if (!_isConnected) {
      _isConnected = true;
      notifyListeners();
    }
    debugPrint('DWIN Display -> Speed: $speed km/h, Batt: $battery%, Temp: $temp°C');
  }
}
