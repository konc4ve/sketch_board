import 'dart:typed_data';

import 'package:sketch_board/feature/drawing_editor/domain/repositories/drawing_editor_repository.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';

class DrawingSubmittedUseCase {
  final DrawingEditorRepository repository;
  DrawingSubmittedUseCase({required this.repository});

  Future<DrawingResult> call({
    required DrawingEntity? drawing,
    required Uint8List drawingBytes,
    required String title,
    required String authorId,
  }) async {
    if (drawing != null) {
      await repository.updateDrawing(
        drawing: drawing,
        drawingBytes: drawingBytes,
        title: title,
      );
      return DrawingResult.updateSuccess;
    } else {
      await repository.saveDrawing(
        authorId: authorId,
        title: title,
        drawingBytes: drawingBytes,
      );
      return DrawingResult.saveSuccess;
    }
  }
}

enum DrawingResult { saveSuccess, updateSuccess }
