import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:niklaar_fintech_smartrob/core/shared/service locator/service_locator.dart';
import 'package:niklaar_fintech_smartrob/features/Onboarding/domain/usecases/complete_onboarding_usecase.dart';

part 'onboarding_notifier.g.dart';

@riverpod
class OnboardingNotifier extends _$OnboardingNotifier {
  late final CompleteOnboardingUseCase _completeOnboarding;

  @override
  void build() {
    _completeOnboarding = sl<CompleteOnboardingUseCase>();
  }

  Future<void> completeOnboarding() async {
    await _completeOnboarding();
  }
}
