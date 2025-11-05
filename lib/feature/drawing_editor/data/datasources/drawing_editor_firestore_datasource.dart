import 'package:cloud_firestore/cloud_firestore.dart';

abstract interface class DrawingEditorFirestoreDatasource {
  Future<DocumentReference> addDrawingMetadata({
    required String drawingUrl,
    required String title,
    required String authorId,
  });

  Future<void> updateDrawingMetadata({
    required String title,
    required String id,
    required String drawingUrl,
  });
}

class DrawingEditorFirestoreDatasourceImpl
    implements DrawingEditorFirestoreDatasource {
  final FirebaseFirestore _firestore;
  DrawingEditorFirestoreDatasourceImpl({required FirebaseFirestore firestore})
    : _firestore = firestore;

  @override
  Future<DocumentReference<Object?>> addDrawingMetadata({
    required String drawingUrl,
    required String title,
    required String authorId,
  }) async {
    return await _firestore.collection('drawings').add({
      'title': title,
      'authorId': authorId,
      'downloadUrl': drawingUrl,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> updateDrawingMetadata({
    required String title,
    required String id,
    required String drawingUrl,
  }) async {
    return await _firestore.collection('drawings').doc(id).update({
      'title': title,
      'downloadUrl': drawingUrl,
    });
  }
}
