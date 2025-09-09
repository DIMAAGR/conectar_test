import 'package:flutter/material.dart';
import 'package:web_app/src/features/login/presentation/view_model/login_view_model.dart';

class LoginView extends StatefulWidget {
  final LoginViewModel viewModel;
  const LoginView({super.key, required this.viewModel});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
