import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';
import 'package:sketch_board/router/router_paths.dart';

class DrawingCard extends StatelessWidget {
  const DrawingCard({
    super.key,
    required this.onDrawingDelete,
    required this.drawing,
  });

  final Function(DrawingEntity drawing) onDrawingDelete;
  final DrawingEntity drawing;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () => _showDeleteDialog(context),
      onTap: () => context.go(RoutePaths.imageEditor, extra: drawing),
      child: Column(
        children: [
          Hero(
            tag: drawing.id,
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(10),
              child: CachedNetworkImage(
                height: 150,
                fit: BoxFit.cover,
                width: double.infinity,
                imageUrl: drawing.imageUrl,
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
              // Image.network(
              //   drawing.imageUrl,
              //   width: double.infinity,
              //   height: 150,
              //   fit: BoxFit.cover,
              // ),
            ),
          ),
          Text(drawing.title, style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Удалить рисунок?'),
        actions: [
          TextButton(onPressed: () => context.pop(), child: Text('Отмена')),
          TextButton(
            onPressed: () {
              onDrawingDelete(drawing);
              context.pop();
            },
            child: Text('Подтвердить'),
          ),
        ],
      ),
    );
  }
}
