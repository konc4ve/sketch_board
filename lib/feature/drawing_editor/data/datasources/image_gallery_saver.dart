import 'dart:typed_data';

import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';



abstract interface class ImageGallerySaverDatasource {
  Future<void> saveImage(Uint8List? imageBytes);
}

class ImageGallerySaverDatasourceImpl implements ImageGallerySaverDatasource {
  @override
  Future<void> saveImage(Uint8List? imageBytes) async {
    try {
      if (imageBytes != null) {
        await ImageGallerySaverPlus.saveImage(imageBytes);
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
