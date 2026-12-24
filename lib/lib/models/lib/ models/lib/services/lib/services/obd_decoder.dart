import 'package:provider/provider.dart';
import '../models/telemetry_data.dart';
import '../models/dtc_model.dart';

class ObdDecoder extends ChangeNotifier {
  TelemetryData? _currentData;
  List<DtcItem> _dtcList = [];

  TelemetryData? get telemetryData => _currentData;
  List<DtcItem> get dtcList => _dtcList;

  void processCanFrame(int id, List<int> bytes) {
    if (id == 0x123 && bytes.length >= 6) {
      final speed = bytes[0] + (bytes[1] << 8);
      final battery = bytes[2];
      final temp = (bytes[3] - 40).toDouble();

      _currentData = TelemetryData(
          speed: speed / 10.0,
          batteryLevel: battery,
          temperature: temp,
          timestamp: DateTime.now());
      notifyListeners();
    } else if (id == 0x7E8) {
      if (bytes.length >= 3 && bytes[0] == 1) {
        final codeCount = bytes[1];
        _dtcList.clear();
        for (int i = 0; i < codeCount && i < 2; i++) {
          final offset = 2 + (i * 3);
          if (offset + 2 < bytes.length) {
            String dtc = 'P${(bytes[offset] & 0x3F)_}{bytes[offset+1].toRadixString(16).padLeft(2, '0').toUpperCase()}';
            _dtcList.add(DtcItem(
                code: dtc,
                description: 'Active Diagnostic Trouble Code',
                isActive: true));
          }
        }
        notifyListeners();
      }
    }
  }

  void clearDtcs() {
    _dtcList.clear();
    notifyListeners();
  }
}
