import 'package:niklaar_fintech_smartrob/features/onboarding/domain/repositories/onboarding_repository.dart';

class CompleteOnboardingUseCase {
  final IOnboardingRepository _repository;

  CompleteOnboardingUseCase(this._repository);

  Future<void> call() {
    return _repository.completeOnboarding();
  }
}
