import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  const SharedPrefsHelper(this._prefs);

  final SharedPreferences _prefs;

  bool getBool(String key, {bool defaultValue = false}) =>
      _prefs.getBool(key) ?? defaultValue;

  Future<void> setBool(String key, {required bool value}) =>
      _prefs.setBool(key, value);
}
