import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sketch_board/common/widget/app_background.dart';
import 'package:sketch_board/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:sketch_board/feature/auth/presentation/widget/widget.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  late final TextEditingController _confirmPasswordController;
  late final TextEditingController _nameController;
  late final TextEditingController _passwordController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    _confirmPasswordController = TextEditingController();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Stack(
            children: [
              Center(
                child: RegistrationForm(
                  nameController: _nameController,
                  emailController: _emailController,
                  passwordController: _passwordController,
                  confirmPasswordController: _confirmPasswordController,
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Уже зарегистрированы?',
                          style: TextStyle(color: Colors.white),
                        ),
                        TextButton(
                          onPressed: () {
                            context.go('/login');
                          },
                          child: Text('Войти'),
                        ),
                      ],
                    ),
                    AuthButton(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      text: Text(
                        'Зарегистрироваться',
                        style: TextStyle(color: Colors.black, fontSize: 18),
                      ),
                      onTap: () {
                        if (_passwordController.text ==
                            _confirmPasswordController.text) {
                          context.read<AuthBloc>().add(
                            AuthSignUpRequested(
                              _passwordController.text,
                              _emailController.text,
                              _nameController.text,
                            ),
                          );
                        } else {
                          _showMatchingPasswords(context);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _showMatchingPasswords(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Пароли не совпадают'),
        actions: [
          TextButton(
            onPressed: () {
              context.pop();
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
}

