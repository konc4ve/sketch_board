import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SvgCircleButton extends StatelessWidget {
  final String assetName;
  final VoidCallback? onPressed;
  final double size;
  final Color backgroundColor;
  final Color iconColor;
  final bool isActive;

  const SvgCircleButton({
    super.key,
    required this.assetName,
    this.onPressed,
    this.size = 45,
    this.backgroundColor = const Color.fromARGB(255, 162, 161, 161),
    this.iconColor = Colors.white,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(

      customBorder: CircleBorder(),
      onTap: onPressed,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isActive ? Colors.white : backgroundColor,
        ),
        child: Center(
          child: SvgPicture.asset(
            assetName,
            width: size * 0.55,
            height: size * 0.55,
            colorFilter: isActive
                ? ColorFilter.mode(Colors.deepPurple, BlendMode.srcIn)
                : ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}







