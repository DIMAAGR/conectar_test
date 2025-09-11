import 'package:web_app/src/core/exceptions/failure.dart';

class ApiFailure extends Failure {
  final String? code;
  ApiFailure({this.code}) : super(message: 'Código de Status Inesperado: ${code ?? 'N/A'}');
}
