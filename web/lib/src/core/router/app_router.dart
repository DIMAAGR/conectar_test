import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import '../../features/login/presentation/view/login_view.dart';
import 'app_routes.dart';

class AppRouter {
  GoRouter call() {
    final getIt = GetIt.instance;
    return GoRouter(
      initialLocation: AppRoutes.login,
      routes: [
        GoRoute(
          path: AppRoutes.login,
          builder: (context, state) => LoginView(viewModel: getIt.get()),
        ),
      ],
    );
  }
}
