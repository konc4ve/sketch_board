

import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';

abstract interface class GalleryRepository {
  Stream<List<DrawingEntity>> watchDrawings(String authorId);
  Future<void> deleteDrawing(DrawingEntity drawing);

}
