import 'package:shared_preferences/shared_preferences.dart';

class PersistenceHelper {
  static const String _key = 'useFirebase';

  static Future<void> setUseFirebase(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }

  static Future<bool> getUseFirebase() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }
}
