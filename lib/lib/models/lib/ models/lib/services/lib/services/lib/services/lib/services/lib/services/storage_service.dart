import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keySelectedDevice = 'selected_device';

  Future<void> saveSelectedDevice(String deviceName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keySelectedDevice, deviceName);
  }

  Future<String?> getSelectedDevice() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keySelectedDevice);
  }
}
