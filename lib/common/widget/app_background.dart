import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  final Widget child;
  const AppBackground({
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/background_gradient.png',
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Image.asset(
              'assets/images/background_pattern.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(color: Colors.black.withAlpha(150)),
        child,
      ],
    );
  }
}
