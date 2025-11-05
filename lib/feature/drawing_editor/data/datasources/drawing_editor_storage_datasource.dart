import 'dart:typed_data';

import 'package:firebase_storage/firebase_storage.dart';

abstract class DrawingEditorStorageDatasource {
  Future<String> uploadDrawing(Uint8List bytes);
  Future<String> updateDrawing(Uint8List bytes, String imageUrl);
}

class DrawingEditorStorageDatasourceImpl
    implements DrawingEditorStorageDatasource {
  final FirebaseStorage _storage;
  DrawingEditorStorageDatasourceImpl({required FirebaseStorage storage})
    : _storage = storage;

  @override
  Future<String> uploadDrawing(Uint8List bytes) async {
    final ref = _storage.ref().child(
      'drawings/${DateTime.now().millisecondsSinceEpoch}.png',
    );
    await ref.putData(bytes, SettableMetadata(contentType: 'image/png'));
    return ref.getDownloadURL();
  }

  @override
  Future<String> updateDrawing(Uint8List bytes, String imageUrl) async {
    final ref = _storage.refFromURL(imageUrl);
    await ref.putData(bytes, SettableMetadata(contentType: 'image/png'));
    return await ref.getDownloadURL();
  }
}
