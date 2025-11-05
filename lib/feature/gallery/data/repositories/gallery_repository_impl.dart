import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sketch_board/feature/gallery/data/datasources/drawing_firestore_datasource.dart';
import 'package:sketch_board/feature/gallery/data/datasources/drawing_storage_datasource.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';
import 'package:sketch_board/feature/gallery/domain/repositories/gallery_repository.dart';

class GalleryRepositoryImpl implements GalleryRepository {
  final DrawingFirestoreDatasource _firestoreDs;
  final DrawingStorageDatasource _storageDs;
  GalleryRepositoryImpl({
    required DrawingFirestoreDatasource firestoreDs,
    required DrawingStorageDatasource storageDs,
  }) : _firestoreDs = firestoreDs,
       _storageDs = storageDs;

  @override
  Future<void> deleteDrawing(DrawingEntity drawing) async {
    await _firestoreDs.deleteDrawing(drawing.id);
    await _storageDs.deleteFile(drawing.imageUrl);
  }

  @override
  Stream<List<DrawingEntity>> watchDrawings(String authorId) {
    return _firestoreDs.watchDrawings(authorId: authorId).map(
      (snapshot) => snapshot.docs.map((doc) {
        final data = doc.data();
  
        return DrawingEntity(
          authorId: data['authorId'],
          createdAt: (data['createdAt'] as Timestamp).toDate(),
          id: doc.id,
          title: data['title'],
          imageUrl: data['downloadUrl'],
        );
      }).toList(),
    );
  }
}
