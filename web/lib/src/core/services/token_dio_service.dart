import 'package:dio/dio.dart';

Dio createTokenDio(Interceptor interceptor) {
  final dio = Dio();

  dio.options.connectTimeout = const Duration(seconds: 15);
  dio.options.receiveTimeout = const Duration(seconds: 15);
  dio.options.sendTimeout = const Duration(seconds: 15);

  dio.interceptors.add(interceptor);
  return dio;
}
