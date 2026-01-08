import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/entities/user_entity.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/repositories/profile_setup_repository.dart';

class LoginUseCase {
  final IProfileSetupRepository _repository;

  LoginUseCase(this._repository);

  Future<UserEntity> call({required String email, required String password}) {
    return _repository.loginUser(email: email, password: password);
  }
}
