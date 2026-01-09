import 'package:niklaar_fintech_smartrob/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:niklaar_fintech_smartrob/features/onboarding/domain/repositories/onboarding_repository.dart';

/// Implementation of [IOnboardingRepository].
///
/// Delegates data persistence to [IOnboardingLocalDataSource].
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
