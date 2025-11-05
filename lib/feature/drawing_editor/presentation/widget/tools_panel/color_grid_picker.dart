import 'package:flutter/material.dart';

const List<Color> rainbowColors = [
  Colors.red,
  Colors.orange,
  Colors.yellow,
  Colors.green,
  Colors.blue,
  Color.fromARGB(255, 33, 33, 243),
  Colors.purple,
];

class ColorGridPicker extends StatelessWidget {
  final Color selectedColor;
  const ColorGridPicker({
    required this.selectedColor,
    required this.onColorSelect,
    super.key,
  });
  final Function(Color color) onColorSelect;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      itemCount: rainbowColors.length,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: rainbowColors.length,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final color = rainbowColors[index];

        return GestureDetector(
          onTap: () => onColorSelect(rainbowColors[index]),
          child: Container(
            decoration: BoxDecoration(
              border: (selectedColor == color)
                  ? BoxBorder.all(color: Colors.white, width: 2)
                  : null,
              color: color,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }
}
