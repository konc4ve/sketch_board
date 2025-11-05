import 'package:cloud_firestore/cloud_firestore.dart';

abstract interface class DrawingFirestoreDatasource {
  Stream<QuerySnapshot<Map<String, dynamic>>> watchDrawings({
    required String authorId,
  });

  Future<void> deleteDrawing(String id);
}

class DrawingFirestoreDatasourceImpl implements DrawingFirestoreDatasource {
  DrawingFirestoreDatasourceImpl({required FirebaseFirestore firestore})
    : _firestore = firestore;

  final FirebaseFirestore _firestore;

  @override
  Stream<QuerySnapshot<Map<String, dynamic>>> watchDrawings({
    required String authorId,
  }) {
    return _firestore
        .collection('drawings')
        .where('authorId', isEqualTo: authorId)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  @override
  Future<void> deleteDrawing(String id) async {
    await _firestore.collection('drawings').doc(id).delete();
  }
}
