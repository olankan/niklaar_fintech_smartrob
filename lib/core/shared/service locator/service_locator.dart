import 'package:flutter_getit/flutter_getit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import 'package:niklaar_fintech_smartrob/core/shared/session/session_manager.dart';

import 'package:niklaar_fintech_smartrob/features/profile_setup/data/repositories/profile_setup_repository_impl.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/repositories/profile_setup_repository.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/usecases/get_user_info_usecase.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/usecases/login_usecase.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/usecases/register_step_one_usecase.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/usecases/register_step_two_usecase.dart';
import 'package:niklaar_fintech_smartrob/features/onboarding/data/datasources/onboarding_local_datasource.dart';
import 'package:niklaar_fintech_smartrob/features/onboarding/data/repositories/onboarding_repository_impl.dart';
import 'package:niklaar_fintech_smartrob/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:niklaar_fintech_smartrob/features/onboarding/domain/usecases/check_onboarding_status_usecase.dart';
import 'package:niklaar_fintech_smartrob/features/onboarding/domain/usecases/complete_onboarding_usecase.dart';

final sl = GetIt.instance;

/// Initializes the Service Locator (GetIt) for dependency injection.
///
/// Registers singletons and lazy singletons for:
/// - Core services (Storage, Session)
/// - Data sources and Repositories
/// - Use cases for various features
void initializeServiceLocator() {
  // Create a single instance of FlutterSecureStorage
  const storage = FlutterSecureStorage();

  // Register the shared storage instance so all consumers get the same object
  sl.registerLazySingleton<FlutterSecureStorage>(() => storage);

  // DATA LAYER

  sl.registerLazySingleton<IProfileSetupRepository>(
    () => ProfileSetupRepositoryImpl(),
  );

  // Onboarding
  sl.registerLazySingleton<IOnboardingLocalDataSource>(
    () => OnboardingLocalDataSource(),
  );
  sl.registerLazySingleton<IOnboardingRepository>(
    () => OnboardingRepositoryImpl(sl<IOnboardingLocalDataSource>()),
  );
  sl.registerLazySingleton(
    () => CheckOnboardingStatusUseCase(sl<IOnboardingRepository>()),
  );
  sl.registerLazySingleton(
    () => CompleteOnboardingUseCase(sl<IOnboardingRepository>()),
  );

  // DOMAIN LAYER (UseCases)
  sl.registerLazySingleton(() => LoginUseCase(sl<IProfileSetupRepository>()));
  sl.registerLazySingleton(
    () => RegisterStepOneUseCase(sl<IProfileSetupRepository>()),
  );
  sl.registerLazySingleton(
    () => RegisterStepTwoUseCase(sl<IProfileSetupRepository>()),
  );
  sl.registerLazySingleton(
    () => GetUserInfoUseCase(sl<IProfileSetupRepository>()),
  );

  // Register Session Manager
  sl.registerLazySingleton<SessionManager>(() => SessionManager());
}
