

import 'package:firebase_storage/firebase_storage.dart';

abstract interface class DrawingStorageDatasource {

  Future<void> deleteFile(String url);
}

class DrawingStorageDatasourceImpl implements DrawingStorageDatasource {
  DrawingStorageDatasourceImpl({required FirebaseStorage storage})
    : _storage = storage;
  final FirebaseStorage _storage;

  @override
  Future<void> deleteFile(String url) async {
    _storage.refFromURL(url).delete();
  }


}
