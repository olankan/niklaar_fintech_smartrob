/// Interface for managing user onboarding state.
abstract class IOnboardingRepository {
  /// Checks if the user has previously completed the onboarding flow.
  Future<bool> isOnboardingCompleted();

  /// Marks the onboarding flow as completed.
  Future<void> completeOnboarding();
}
