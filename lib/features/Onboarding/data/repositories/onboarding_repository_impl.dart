import 'package:niklaar_fintech_smartrob/features/Onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:niklaar_fintech_smartrob/features/Onboarding/domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements IOnboardingRepository {
  final IOnboardingLocalDataSource _localDataSource;

  OnboardingRepositoryImpl(this._localDataSource);

  @override
  Future<void> completeOnboarding() {
    return _localDataSource.completeOnboarding();
  }

  @override
  Future<bool> isOnboardingCompleted() {
    return _localDataSource.isOnboardingCompleted();
  }
}
