import 'package:flutter/material.dart';

class PageTitle extends StatelessWidget {
  final String title;
  const PageTitle({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: 'EpilepsySans',
        fontWeight: FontWeight.bold,
        fontSize: 30,
        color: Colors.white,
        shadows: [
          Shadow(
            color: const Color.fromARGB(255, 122, 69, 215),
            blurRadius: 50,
          ),
        ],
      ),
    );
  }
}
