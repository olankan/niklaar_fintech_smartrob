import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/repositories/profile_setup_repository.dart';

class RegisterStepOneUseCase {
  final IProfileSetupRepository _repository;

  RegisterStepOneUseCase(this._repository);

  Future<void> call({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
  }) {
    return _repository.registerStepOne(
      firstName: firstName,
      lastName: lastName,
      email: email,
      phoneNumber: phoneNumber,
    );
  }
}
