import 'package:get_it/get_it.dart';

import '../../features/login/presentation/view_model/login_view_model.dart';

final getIt = GetIt.instance;

void setupInjector() {
  ///
  ///
  /// Secure Storage
  ///
  ///

  ///
  ///
  /// Services
  ///
  ///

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
  getIt.registerLazySingleton<LoginViewModel>(() => LoginViewModel());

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
}
