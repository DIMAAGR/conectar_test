abstract class Failure implements Exception {
  final String message;
  Failure({this.message = 'Houve um erro inesperado'});

  @override
  String toString() => message;
}
