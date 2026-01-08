import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:niklaar_fintech_smartrob/core/api/tokens.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/usecases/get_user_info_usecase.dart';
import 'package:niklaar_fintech_smartrob/core/shared/service%20locator/service_locator.dart';

/// User data model
class UserData {
  final String? userId;
  final String? profileId;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phoneNumber;
  final Map<String, dynamic>? fullUserData;

  const UserData({
    this.userId,
    this.profileId,
    this.firstName,
    this.lastName,
    this.email,
    this.phoneNumber,
    this.fullUserData,
  });

  UserData copyWith({
    String? userId,
    String? profileId,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    Map<String, dynamic>? fullUserData,
  }) {
    return UserData(
      userId: userId ?? this.userId,
      profileId: profileId ?? this.profileId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      fullUserData: fullUserData ?? this.fullUserData,
    );
  }

  static const empty = UserData();

  bool get isEmpty =>
      userId == null &&
      profileId == null &&
      firstName == null &&
      lastName == null &&
      email == null;
}

/// User state notifier
class UserNotifier extends StateNotifier<AsyncValue<UserData>> {
  UserNotifier() : super(const AsyncValue.data(UserData.empty));

  final _getUserInfo = sl<GetUserInfoUseCase>();

  /// Fetch user info from API and store in both provider and secure storage
  Future<void> fetchAndStoreUserInfo() async {
    state = const AsyncValue.loading();

    try {
      final userEntity = await _getUserInfo();
      // Map UserEntity -> Map/UserData
      // Existing logic expected a Map. New UseCase returns UserEntity.
      // We need to adapt this.
      print('✅ [USER_PROVIDER] Fetched user info: ${userEntity.email}');

      final userId = userEntity.id;
      final profileId = userEntity.profileId;
      final firstName = userEntity.firstName ?? '';
      final lastName = userEntity.lastName ?? '';
      final email = userEntity.email ?? '';
      final phoneNumber = userEntity.phoneNumber ?? '';

      // API returned flat structure. UserEntity abstracts this.
      // UserData in provider expects 'fullUserData' map if we want to keep that compatible?
      // Or we can just build UserData from the defined fields.

      // Store in secure storage for persistence
      if (userId != null && userId.isNotEmpty) {
        await storage.write(key: 'user_id', value: userId);
        print('✅ [USER_PROVIDER] Stored user ID: $userId');
      }

      if (profileId != null && profileId.isNotEmpty) {
        await storage.write(key: 'profile_id', value: profileId);
        print('✅ [USER_PROVIDER] Stored profile ID: $profileId');
      }

      if (firstName.isNotEmpty) {
        await storage.write(key: 'first_name', value: firstName);
      }
      if (lastName.isNotEmpty) {
        await storage.write(key: 'last_name', value: lastName);
      }
      if (email.isNotEmpty) {
        await storage.write(key: 'email', value: email);
      }
      if (phoneNumber.isNotEmpty) {
        await storage.write(key: 'phone_number', value: phoneNumber);
      }

      // Update provider state
      final userData = UserData(
        userId: userId,
        profileId: profileId,
        firstName: firstName,
        lastName: lastName,
        email: email,
        phoneNumber: phoneNumber,
        fullUserData:
            null, // UserEntity doesn't expose the raw map anymore, which is safer.
      );

      state = AsyncValue.data(userData);
      print('✅ [USER_PROVIDER] User data stored in provider');
    } catch (e, stack) {
      print('❌ [USER_PROVIDER] Error fetching user info: $e');
      state = AsyncValue.error(e, stack);
    }
  }

  /// Load user data from secure storage (for offline access)
  Future<void> loadFromStorage() async {
    try {
      final userId = await storage.read(key: 'user_id');
      final firstName = await storage.read(key: 'first_name');
      final lastName = await storage.read(key: 'last_name');
      final email = await storage.read(key: 'email');
      final phoneNumber = await storage.read(key: 'phone_number');

      final userData = UserData(
        userId: userId,
        profileId: userId, // Using user_id as profile ID fallback
        firstName: firstName,
        lastName: lastName,
        email: email,
        phoneNumber: phoneNumber,
      );

      state = AsyncValue.data(userData);
      print('✅ [USER_PROVIDER] Loaded user data from storage');
    } catch (e, stack) {
      print('❌ [USER_PROVIDER] Error loading from storage: $e');
      state = AsyncValue.error(e, stack);
    }
  }

  /// Clear user data from provider and storage
  Future<void> clearUserData() async {
    await storage.delete(key: 'user_id');
    await storage.delete(key: 'profile_id');
    await storage.delete(key: 'first_name');
    await storage.delete(key: 'last_name');
    await storage.delete(key: 'email');
    await storage.delete(key: 'phone_number');

    state = const AsyncValue.data(UserData.empty);
    print('✅ [USER_PROVIDER] Cleared user data');
  }

  /// Update specific user field in both provider and storage
  Future<void> updateUserField(String key, String value) async {
    final currentData = state.value ?? UserData.empty;

    await storage.write(key: key, value: value);

    UserData updatedData;
    switch (key) {
      case 'first_name':
        updatedData = currentData.copyWith(firstName: value);
        break;
      case 'last_name':
        updatedData = currentData.copyWith(lastName: value);
        break;
      case 'email':
        updatedData = currentData.copyWith(email: value);
        break;
      case 'phone_number':
        updatedData = currentData.copyWith(phoneNumber: value);
        break;
      default:
        return;
    }

    state = AsyncValue.data(updatedData);
    print('✅ [USER_PROVIDER] Updated $key: $value');
  }
}

/// Global user provider
final userProvider = StateNotifierProvider<UserNotifier, AsyncValue<UserData>>(
  (ref) => UserNotifier(),
);
