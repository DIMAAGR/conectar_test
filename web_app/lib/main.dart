import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:web_app/src/core/app/app.dart';
import 'package:web_app/src/core/di/injector.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: ".env");
  } catch (e, s) {
    debugPrint('dotenv load failed: $e\n$s');
  }
  setupInjector();
  runApp(const MainApp());
}
