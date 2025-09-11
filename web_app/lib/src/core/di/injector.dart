import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:web_app/src/features/login/domain/use_cases/login_use_case.dart';
import 'package:web_app/src/features/login/domain/use_cases/user_info_use_case.dart';

import '../../features/login/presentation/view_model/login_view_model.dart';
import '../../features/shared/data/services/auth_service.dart';
import '../../features/shared/domain/auth_service.dart';

final getIt = GetIt.instance;

void setupInjector() {
  ///
  ///
  /// Secure Storage
  ///
  ///
  if (!getIt.isRegistered<FlutterSecureStorage>()) {
    getIt.registerLazySingleton<FlutterSecureStorage>(() => const FlutterSecureStorage());
  }

  ///
  ///
  /// Services
  ///
  ///
  if (!getIt.isRegistered<AuthService>()) {
    getIt.registerFactory<AuthService>(() => AuthServiceImpl(getIt<FlutterSecureStorage>()));
  }

  ///
  ///
  /// HTTP Client
  ///
  ///

  ///
  ///
  /// Repositories
  ///
  ///

  ///
  ///
  /// View-Models
  ///
  ///

  // ===================================================
  // Login View
  // ===================================================
  if (!getIt.isRegistered<LoginViewModel>()) {
    getIt.registerLazySingleton<LoginViewModel>(
      () => LoginViewModel(loginUseCase: getIt<ILoginUseCase>(), authService: getIt<AuthService>()),
    );
  }
  // ===================================================
  // Dashboard View
  // ===================================================

  // ===================================================
  // User Register View
  // ===================================================

  // ===================================================
  // Users View
  // ===================================================

  // ===================================================
  // User Profile View
  // ===================================================

  ///
  ///
  /// UseCases
  ///
  ///
  if (!getIt.isRegistered<ILoginUseCase>()) {
    getIt.registerFactory<ILoginUseCase>(() => LoginUseCase());
  }
  if (!getIt.isRegistered<IUserInfoUseCase>()) {
    getIt.registerFactory<IUserInfoUseCase>(() => UserInfoUseCase());
  }
}
