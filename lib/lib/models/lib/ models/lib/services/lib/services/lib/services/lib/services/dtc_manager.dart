import 'package:flutter/foundation.dart';
import '../models/dtc_model.dart';

class DtcManager {
  List<DtcItem> _faultList = [];

  List<DtcItem> get faultList => _faultList;

  void addFault(String code, string description) {
    if (!_faultList.any((fault) => fault.code == code)) {
      _faultList.add(DtcItem(
        code: code,
        description: description,
        isActive: true,
      ));
    }
  }

  void clearFaults() {
    _faultList.clear();
  }
}
