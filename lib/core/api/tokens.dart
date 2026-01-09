import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:niklaar_fintech_smartrob/core/shared/session/session_manager.dart';

// Singleton FlutterSecureStorage instance
/// A singleton wrapper around [FlutterSecureStorage].
///
/// Ensures a single instance is used throughout the app with the correct
/// platform-specific options (e.g., encrypted shared preferences on Android).
class SecureStorage {
  SecureStorage._privateConstructor();

  static final FlutterSecureStorage _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  // Public accessor to get the singleton storage instance
  static FlutterSecureStorage get instance => _storage;
}

// For backward compatibility, export the storage instance
final storage = SecureStorage.instance;

// When set to true the app should redirect the user to the login screen
// (used for startup recovery when secure storage decryption fails).
bool forceRedirectToLogin = false;

// In-memory cache
String? _inMemoryAccessToken;
String? _inMemoryRefreshToken;

/// Loads tokens from secure storage into memory on app startup.
///
/// This reduces the need for async storage reads during active usage.
/// Handles potential storage corruption by clearing data if reading fails.
Future<void> warmUpTokenMemory() async {
  try {
    _inMemoryAccessToken = await storage.read(key: 'access_token');
    _inMemoryRefreshToken = await storage.read(key: 'refresh_token');

    assert(() {
      debugPrint('🔑 Access Token loaded: ${_inMemoryAccessToken != null}');
      debugPrint('♻️ Refresh Token loaded: ${_inMemoryRefreshToken != null}');
      return true;
    }());
  } catch (e) {
    // Handle BadPaddingException and other storage errors
    debugPrint('⚠️ Error reading from secure storage: $e');
    debugPrint('🧹 Clearing corrupted secure storage data...');

    try {
      // Clear all secure storage to recover from corruption
      await storage.deleteAll();
      _inMemoryAccessToken = null;
      _inMemoryRefreshToken = null;
      debugPrint('✅ Secure storage cleared successfully');
    } catch (clearError) {
      debugPrint('❌ Error clearing secure storage: $clearError');
      // Reset in-memory cache even if deletion fails
      _inMemoryAccessToken = null;
      _inMemoryRefreshToken = null;
    }
  }
}

// Get access token: check memory first, fallback to secure storage
/// Retrieves the access token, prioritizing the in-memory cache.
Future<String?> getAccessToken() async {
  try {
    if (_inMemoryAccessToken != null) return _inMemoryAccessToken;
    _inMemoryAccessToken = await storage.read(key: 'access_token');
    return _inMemoryAccessToken;
  } catch (e) {
    debugPrint('⚠️ Error reading access token: $e');
    _inMemoryAccessToken = null;
    return null;
  }
}

// Get refresh token: check memory first, fallback to secure storage
/// Retrieves the refresh token, prioritizing the in-memory cache.
Future<String?> getRefreshToken() async {
  try {
    if (_inMemoryRefreshToken != null) return _inMemoryRefreshToken;
    _inMemoryRefreshToken = await storage.read(key: 'refresh_token');
    return _inMemoryRefreshToken;
  } catch (e) {
    debugPrint('⚠️ Error reading refresh token: $e');
    _inMemoryRefreshToken = null;
    return null;
  }
}

// Save tokens to memory and storage
/// Persists new tokens to both in-memory cache and secure storage.
Future<void> saveTokens(String accessToken, String refreshToken) async {
  try {
    _inMemoryAccessToken = accessToken;
    _inMemoryRefreshToken = refreshToken;

    await storage.write(key: 'access_token', value: accessToken);
    await storage.write(key: 'refresh_token', value: refreshToken);
  } catch (e) {
    debugPrint('⚠️ Error saving tokens to secure storage: $e');
    // Keep in-memory tokens even if storage fails
    _inMemoryAccessToken = accessToken;
    _inMemoryRefreshToken = refreshToken;
    rethrow; // Propagate error so caller knows storage failed
  }
}

// Clear everything
// NOTE: When calling this from a widget with Riverpod access, also call:
// ref.read(userProvider.notifier).clearUserData()
Future<void> handleLogout() async {
  _inMemoryAccessToken = null;
  _inMemoryRefreshToken = null;

  try {
    // Clear all authentication and user data
    await storage.delete(key: 'access_token');
    await storage.delete(key: 'refresh_token');
    await storage.delete(key: 'user_id');
    await storage.delete(key: 'profile_id');
    await storage.delete(key: 'first_name');
    await storage.delete(key: 'last_name');
    await storage.delete(key: 'email');
    await storage.delete(key: 'phone_number');
    await storage.delete(key: 'name');
    await storage.delete(key: 'phone');

    // Clear biometric settings
    await storage.delete(key: 'biometric_enabled');

    // Clear any other app-specific data
    await storage.delete(key: 'is_plaid_connected');

    // Clear session tracking data
    await SessionManager.clearAll();
  } catch (e) {
    debugPrint('⚠️ Error during logout cleanup: $e');
    // Try to delete all as a fallback
    try {
      await storage.deleteAll();
    } catch (deleteAllError) {
      debugPrint('❌ Error clearing all secure storage: $deleteAllError');
    }
  }
}
