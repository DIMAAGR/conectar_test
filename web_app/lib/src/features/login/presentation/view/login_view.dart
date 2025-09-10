import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:web_app/src/core/state/view_model_state.dart';
import 'package:web_app/src/core/theme/app_text_styles.dart';
import 'package:web_app/src/features/login/presentation/view_model/login_view_model.dart';
import 'package:web_app/src/features/shared/presentation/widgets/conectar_logo.dart';
import 'package:web_app/src/features/shared/presentation/widgets/conectar_primary_button.dart';
import 'package:web_app/src/features/shared/presentation/widgets/conectar_text_form_field.dart';

class LoginView extends StatefulWidget {
  final LoginViewModel viewModel;
  const LoginView({super.key, required this.viewModel});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    emailController.addListener(() {
      widget.viewModel.email.value = emailController.text;
    });
    passwordController.addListener(() {
      widget.viewModel.password.value = passwordController.text;
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 332),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              ConectarLogo(size: 80),
              const SizedBox(height: 64),
              SizedBox(
                width: 300,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Bem-Vindo', style: AppTextStyles.h5),
                    Text(
                      'Insira suas credenciais abaixo para \nacessar a sua conta.',
                      style: AppTextStyles.body1Bold,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => ConectarTextFormField(
                  hintText: 'Email',
                  controller: emailController,
                  errorText: widget.viewModel.loginState.value is ErrorState
                      ? 'Email ou senha inválidos'
                      : null,
                ),
              ),
              const SizedBox(height: 8),
              ConectarTextFormField(
                hintText: 'Senha',
                obscureText: true,
                controller: passwordController,
              ),
              const SizedBox(height: 16),
              Obx(() {
                final canLogin =
                    widget.viewModel.email.value.isNotEmpty &&
                    widget.viewModel.password.value.isNotEmpty;

                return SizedBox(
                  width: 300,
                  child: ConectarPrimaryButton(
                    text: 'Entrar',
                    isLoading: widget.viewModel.loginState.value is LoadingState,
                    onPressed: canLogin ? widget.viewModel.doLogin : null,
                  ),
                );
              }),
              SizedBox(height: 104),
            ],
          ),
        ),
      ),
    );
  }
}
