import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sketch_board/feature/auth/presentation/bloc/auth_bloc.dart';

class AuthButtons extends StatelessWidget {
  const AuthButtons({
    required this.onTapSignUp,
    required this.onTapSignIn,
    super.key,
  });

  final VoidCallback onTapSignIn;
  final VoidCallback onTapSignUp;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        AuthButton(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 160, 61, 196),
                const Color.fromARGB(255, 71, 58, 183),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),

            borderRadius: BorderRadius.circular(10),
          ),
          text: Text(
            'Войти',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          onTap: onTapSignIn,
        ),
        SizedBox(height: 10),
        AuthButton(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          onTap: onTapSignUp,
          text: Text(
            'Регистрация',
            style: TextStyle(color: Colors.black, fontSize: 18),
          ),
        ),
      ],
    );
  }
}

class AuthButton extends StatelessWidget {
  const AuthButton({
    required this.decoration,
    required this.text,
    super.key,
    required this.onTap,
  });

  final Widget text;
  final BoxDecoration decoration;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: decoration,
        child: Center(child: text),
      ),
    );
  }
}
