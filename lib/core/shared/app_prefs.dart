import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static const String _isFirstLaunchKey = "is_first_launch";

  /// Set is_first_launch to true
  static Future<void> setFirstLaunchTrue() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isFirstLaunchKey, true);
  }

  /// Set is_first_launch to false
  static Future<void> setFirstLaunchFalse() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isFirstLaunchKey, false);
  }

  /// Optional: Get the value of is_first_launch (defaults to true if not set)
  static Future<bool> isFirstLaunch() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isFirstLaunchKey) ?? true;
  }
}
