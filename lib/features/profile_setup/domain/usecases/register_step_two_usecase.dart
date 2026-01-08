import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/entities/user_entity.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/repositories/profile_setup_repository.dart';

class RegisterStepTwoUseCase {
  final IProfileSetupRepository _repository;

  RegisterStepTwoUseCase(this._repository);

  Future<UserEntity> call({
    required String username,
    required String password,
    required String passwordConfirmation,
    String? referralCode,
  }) {
    return _repository.registerStepTwo(
      username: username,
      password: password,
      passwordConfirmation: passwordConfirmation,
      referralCode: referralCode,
    );
  }
}
