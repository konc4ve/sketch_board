import 'package:flutter/material.dart';
import 'package:sketch_board/feature/auth/presentation/widget/widget.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
  }) ;

  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const PageTitle(title: 'Вход'),
        SizedBox(height: 10),
        GlassInputCard(
          controller: emailController,
          fieldLabel: 'e-mail',
          hintText: 'Введите электронную почту',
        ),
        SizedBox(height: 20),
        GlassInputCard(
          obscureText: true,
          controller: passwordController,
          fieldLabel: 'Пароль',
          hintText: 'Введите пароль',
        ),
      ],
    );
  }
}
