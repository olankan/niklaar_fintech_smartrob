import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/entities/user_entity.dart';

abstract class IProfileSetupRepository {
  Future<UserEntity> loginUser({
    required String email,
    required String password,
  });

  Future<void> registerStepOne({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
  });

  Future<UserEntity> registerStepTwo({
    required String username,
    required String password,
    required String passwordConfirmation,
    String? referralCode,
  });

  Future<UserEntity> getUserInfo();
}
