import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:web_app/src/core/theme/app_theme.dart';

import '../router/app_router.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Conectar Clientes',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: AppRouter()(),
      theme: AppTheme.lightTheme(),
    );
  }
}
