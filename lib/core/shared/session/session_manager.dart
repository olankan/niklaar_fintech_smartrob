import 'package:niklaar_fintech_smartrob/core/api/tokens.dart';

class SessionManager {
  // Use the shared secure storage instance to ensure consistent options
  static final _storage = storage;
  static const String _freshLoginKey = 'fresh_login_session';
  static const String _lastAppStateKey = 'last_app_state';
  static const String _appLaunchSourceKey = 'app_launch_source';

  /// Mark that user just completed a fresh login via authentication
  static Future<void> markFreshLogin() async {
    await _storage.write(key: _freshLoginKey, value: 'true');
    await _storage.write(
      key: _appLaunchSourceKey,
      value: 'user_authentication',
    );
    // print(
    //   '🔐 SessionManager.markFreshLogin() - Fresh login via authentication marked',
    // );
  }

  /// Mark that app was launched/relaunched with existing tokens
  static Future<void> markAppRelaunch() async {
    await _storage.write(key: _appLaunchSourceKey, value: 'app_relaunch');
    // print('🚀 SessionManager.markAppRelaunch() - App relaunch marked');
  }

  /// Check if this is a fresh login session
  static Future<bool> isFreshLogin() async {
    final value = await _storage.read(key: _freshLoginKey);
    final result = value == 'true';
    // print('🔍 SessionManager.isFreshLogin() - Result: $result (raw: "$value")');
    return result;
  }

  /// Clear the fresh login flag (call this after HomeScreen loads)
  static Future<void> clearFreshLoginFlag() async {
    await _storage.delete(key: _freshLoginKey);
  }

  /// Mark when app goes to background
  static Future<void> markAppBackground() async {
    await _storage.write(key: _lastAppStateKey, value: 'background');
    // print('📱 App went to background');
  }

  /// Mark when app comes to foreground
  static Future<void> markAppForeground() async {
    await _storage.write(key: _lastAppStateKey, value: 'foreground');
    // print('📱 App came to foreground');
  }

  /// Check if app was previously in background
  static Future<bool> wasInBackground() async {
    final value = await _storage.read(key: _lastAppStateKey);
    return value == 'background';
  }

  /// Check if biometric should be triggered on home navigation
  static Future<bool> shouldTriggerBiometric() async {
    // print('🔍 SessionManager.shouldTriggerBiometric() - Starting check');

    final isFresh = await isFreshLogin();
    final wasBackground = await wasInBackground();
    final launchSource = await _storage.read(key: _appLaunchSourceKey);

    // Only skip biometric if it's a fresh login via user authentication
    // App relaunch should ALWAYS trigger biometric for security
    if (isFresh && launchSource == 'user_authentication') {
      // print('🚫 Skipping biometric - fresh user authentication detected');
      return false;
    }

    // Trigger biometric for:
    // - App relaunch with existing tokens
    // - App coming from background
    // - Normal navigation
    if (launchSource == 'app_relaunch') {
      // print('✅ Should trigger biometric - app relaunch detected');
    } else if (wasBackground) {
      // print('✅ Should trigger biometric - app was in background');
    } else {
      // print('✅ Should trigger biometric - normal navigation');
    }

    return true;
  }

  /// Clear all session data
  static Future<void> clearAll() async {
    await _storage.delete(key: _freshLoginKey);
    await _storage.delete(key: _lastAppStateKey);
    await _storage.delete(key: _appLaunchSourceKey);
    // print('🧹 All session data cleared');
  }
}
