import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sketch_board/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:sketch_board/feature/auth/presentation/widget/widget.dart';


class RegistrationForm extends StatelessWidget {
  const RegistrationForm({
    super.key,
    required TextEditingController nameController,
    required TextEditingController emailController,
    required TextEditingController passwordController,
    required TextEditingController confirmPasswordController,
  }) : _nameController = nameController,
       _emailController = emailController,
       _passwordController = passwordController,
       _confirmPasswordController = confirmPasswordController;

  final TextEditingController _nameController;
  final TextEditingController _emailController;
  final TextEditingController _passwordController;
  final TextEditingController _confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        PageTitle(title: 'Регистрация'),
        SizedBox(height: 10),
        GlassInputCard(
          controller: _nameController,
          fieldLabel: 'Имя',
          hintText: 'Введите ваше имя',
        ),
        SizedBox(height: 20),
        GlassInputCard(
          controller: _emailController,
          fieldLabel: 'e-mail',
          hintText: 'Ваша электронная почта',
        ),
        Divider(height: 40, color: Colors.white.withAlpha(80)),
        GlassInputCard(
          obscureText: true,
          controller: _passwordController,
          fieldLabel: 'Пароль',
          hintText: '8-16 символов',
        ),
        SizedBox(height: 20),
        GlassInputCard(
          obscureText: true,
          controller: _confirmPasswordController,
          fieldLabel: 'Подтверждение пароля',
          hintText: '8-16 символов',
        ),
        SizedBox(height: 10),
        Align(
          alignment: Alignment.center,
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is AuthError &&
                  state.errorType == AuthErrorType.registration) {
                return Text(
                  state.errorMessage,
                  style: TextStyle(color: Colors.red),
                );
              }
              return SizedBox.shrink();
            },
          ),
        ),
      ],
    );
  }
}
