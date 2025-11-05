import 'package:flutter/material.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';
import 'package:sketch_board/feature/gallery/presentation/widget/drawing_card.dart';

class GalleryGrid extends StatelessWidget {
  const GalleryGrid({
    super.key,
    required this.onDrawingDelete,
    required this.drawings,
  });

  final List<DrawingEntity> drawings;
  final void Function(DrawingEntity drawing) onDrawingDelete;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      itemCount: drawings.length,
      itemBuilder: (context, index) {
        final drawing = drawings[index];
        return Padding(
          padding: const EdgeInsets.all(10.0),
          child: DrawingCard(
            onDrawingDelete: onDrawingDelete,
            drawing: drawing,
          ),
        );
      },
    );
  }
}
