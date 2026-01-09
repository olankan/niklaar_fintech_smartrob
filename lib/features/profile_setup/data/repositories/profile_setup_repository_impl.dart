import 'package:niklaar_fintech_smartrob/core/api/tokens.dart';

import 'package:niklaar_fintech_smartrob/features/profile_setup/data/models/user_model.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/entities/user_entity.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/repositories/profile_setup_repository.dart';

class ProfileSetupRepositoryImpl implements IProfileSetupRepository {
  ProfileSetupRepositoryImpl();

  /// Persists authentication tokens if they exist in the user model.
  Future<void> _saveTokensIfPresent(UserModel user) async {
    if (user.accessToken != null && user.accessToken!.isNotEmpty) {
      await saveTokens(user.accessToken!, user.refreshToken ?? '');
    }
  }

  @override
  Future<UserEntity> getUserInfo() async {
    // START MOCK
    await Future.delayed(const Duration(seconds: 2));
    return const UserModel(
      id: 'mock_id',
      email: 'mock@example.com',
      firstName: 'Mock',
      lastName: 'User',
      phoneNumber: '+1234567890',
      isVerified: true,
    );
    // END MOCK
  }

  @override
  Future<UserEntity> loginUser({
    required String email,
    required String password,
  }) async {
    // START MOCK
    await Future.delayed(const Duration(seconds: 2));
    final mockUser = const UserModel(
      id: 'mock_id',
      email: 'mock@example.com',
      firstName: 'Mock',
      lastName: 'User',
      phoneNumber: '+1234567890',
      isVerified: true,
      accessToken: 'mock_access_token',
      refreshToken: 'mock_refresh_token',
    );
    await _saveTokensIfPresent(mockUser);
    return mockUser;
    // END MOCK
  }

  @override
  Future<void> registerStepOne({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
  }) async {
    // START MOCK
    await Future.delayed(const Duration(seconds: 2));
    return;
    // END MOCK
  }

  @override
  Future<UserEntity> registerStepTwo({
    required String username,
    required String password,
    required String passwordConfirmation,
    String? referralCode,
  }) async {
    // START MOCK
    await Future.delayed(const Duration(seconds: 2));
    final mockUser = const UserModel(
      id: 'mock_id',
      email: 'mock@example.com',
      firstName: 'Mock',
      lastName: 'User',
      phoneNumber: '+1234567890',
      isVerified: true,
      accessToken: 'mock_access_token',
      refreshToken: 'mock_refresh_token',
    );
    await _saveTokensIfPresent(mockUser);
    return mockUser;
    // END MOCK
  }
}
