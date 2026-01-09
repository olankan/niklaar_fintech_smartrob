import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/entities/user_entity.dart';

/// Repository interface for user profile management.
///
/// Handles authentication, registration steps, and fetching user details.
abstract class IProfileSetupRepository {
  /// Authenticates a user with [email] and [password].
  Future<UserEntity> loginUser({
    required String email,
    required String password,
  });

  /// Completes the first step of registration (personal details).
  Future<void> registerStepOne({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
  });

  /// Completes the second step of registration (account credentials).
  Future<UserEntity> registerStepTwo({
    required String username,
    required String password,
    required String passwordConfirmation,
    String? referralCode,
  });

  /// Retrieves the currently authenticated user's information.
  Future<UserEntity> getUserInfo();
}
