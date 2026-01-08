import 'package:shared_preferences/shared_preferences.dart';

abstract class IOnboardingLocalDataSource {
  Future<bool> isOnboardingCompleted();
  Future<void> completeOnboarding();
}

class OnboardingLocalDataSource implements IOnboardingLocalDataSource {
  static const String _kOnboardingCompletedKey = 'onboarding_completed';

  @override
  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kOnboardingCompletedKey, true);
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_kOnboardingCompletedKey) ?? false;
  }
}
