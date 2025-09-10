import 'package:web_app/src/core/exceptions/failure.dart';

class LoginFailure extends Failure {
  LoginFailure({super.message = 'Login ou senha inválidos'});
}
