import 'package:flutter/material.dart';

class SketchBoardAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget child;
  const SketchBoardAppBar({required this.child, super.key});
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(13),
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(color: Colors.white.withAlpha(60)),
            BoxShadow(
              blurStyle: BlurStyle.inner,
              color: const Color.fromARGB(255, 22, 12, 36),
              spreadRadius: 20,
              blurRadius: 80,
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}
