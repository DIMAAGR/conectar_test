import 'package:get/get_rx/get_rx.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:web_app/src/core/exceptions/failure.dart';
import 'package:web_app/src/core/state/view_model_state.dart';
import 'package:web_app/src/features/login/domain/use_cases/login_use_case.dart';
import 'package:web_app/src/features/shared/domain/auth_service.dart';

class LoginViewModel extends GetxController {
  final ILoginUseCase _loginUseCase;
  final AuthService _authService;

  LoginViewModel({required ILoginUseCase loginUseCase, required AuthService authService})
    : _loginUseCase = loginUseCase,
      _authService = authService;

  Rx<String> email = ''.obs;
  Rx<String> password = ''.obs;

  Rx<ViewModelState<Failure, void>> loginState = Rx<ViewModelState<Failure, void>>(InitialState());
  Rx<ViewModelState<Failure, void>> userState = Rx<ViewModelState<Failure, void>>(InitialState());

  void setEmail(String value) => email.value = value;
  void setPassword(String value) => password.value = value;

  Future<void> doLogin() async {
    loginState.value = LoadingState();
    await Future.delayed(const Duration(seconds: 3));
    final result = await _loginUseCase.call(email: email.value, password: password.value);
    result.fold((failure) => loginState.value = ErrorState(failure), (token) {
      loginState.value = SuccessState(null);
      getUserData();
      _authService.setToken(token);
    });
  }

  Future<void> getUserData() async {
    await Future.delayed(const Duration(seconds: 3));
  }
}
