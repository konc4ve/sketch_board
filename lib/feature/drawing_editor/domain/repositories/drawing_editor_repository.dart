import 'dart:typed_data';

import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';

abstract interface class DrawingEditorRepository {
  Future<void> exportDrawing({required Uint8List? drawingBytes});

  Future<void> updateDrawing({
    required DrawingEntity drawing,
    required Uint8List drawingBytes,
    required String title,
  });
  Future<void> saveDrawing({
    required String authorId,
    required String title,
    required Uint8List drawingBytes,
  });

  Future<Uint8List?> loadBackgroundImage();
}
