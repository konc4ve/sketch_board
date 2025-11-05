import 'package:flutter/material.dart';
import 'package:sketch_board/common/widget/widget.dart';

class LoadingPage extends StatelessWidget {
  const LoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Center(
        child: SizedBox(
          width: 200,
          height: 200,
          child: CircularProgressIndicator(),
        ),
      ),
    );
  }
}
