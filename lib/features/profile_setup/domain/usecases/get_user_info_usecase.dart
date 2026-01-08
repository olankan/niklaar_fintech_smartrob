import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/entities/user_entity.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/repositories/profile_setup_repository.dart';

class GetUserInfoUseCase {
  final IProfileSetupRepository _repository;

  GetUserInfoUseCase(this._repository);

  Future<UserEntity> call() {
    return _repository.getUserInfo();
  }
}
