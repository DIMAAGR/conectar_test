import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:web_app/src/core/di/injector.dart';
import 'package:web_app/src/features/login/presentation/view/login_view.dart';
import 'package:web_app/src/features/login/presentation/view_model/login_view_model.dart';
import 'app_routes.dart';

GoRouter buildRouter() {
  return GoRouter(
    initialLocation: AppRoutes.login,
    debugLogDiagnostics: kDebugMode,
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => LoginView(viewModel: getIt<LoginViewModel>()),
      ),
    ],
  );
}
