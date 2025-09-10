import 'package:flutter/material.dart';
import 'package:web_app/src/core/theme/app_theme.dart';
import 'package:web_app/src/core/router/app_router.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = buildRouter();
    return MaterialApp.router(
      title: 'Conectar Clientes',
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: AppTheme.lightTheme(),
    );
  }
}
