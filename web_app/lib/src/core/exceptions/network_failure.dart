import 'package:web_app/src/core/exceptions/failure.dart';

class NetworkFailure extends Failure {
  NetworkFailure({super.message = 'Não foi possível conectar ao servidor'});
}
