import 'package:niklaar_fintech_smartrob/features/onboarding/domain/repositories/onboarding_repository.dart';

class CheckOnboardingStatusUseCase {
  final IOnboardingRepository _repository;

  CheckOnboardingStatusUseCase(this._repository);

  Future<bool> call() {
    return _repository.isOnboardingCompleted();
  }
}
