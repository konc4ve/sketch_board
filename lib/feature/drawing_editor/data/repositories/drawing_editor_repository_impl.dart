import 'dart:typed_data';

import 'package:sketch_board/feature/drawing_editor/data/datasources/drawing_editor_firestore_datasource.dart';
import 'package:sketch_board/feature/drawing_editor/data/datasources/drawing_editor_storage_datasource.dart';
import 'package:sketch_board/feature/drawing_editor/data/datasources/image_gallery_saver.dart';
import 'package:sketch_board/feature/drawing_editor/data/datasources/image_picker_datasource.dart';

import 'package:sketch_board/feature/drawing_editor/domain/repositories/drawing_editor_repository.dart';
import 'package:sketch_board/feature/gallery/domain/entities/drawing_entity.dart';

class DrawingEditorRepositoryImpl implements DrawingEditorRepository {
  final ImageGallerySaverDatasource _imageGallerySaverDatasource;
  final DrawingEditorFirestoreDatasource _dEFirestoreDs;
  final ImagePickerDatasource _imagePickerDs;
  final DrawingEditorStorageDatasource _dEStorageDs;

  DrawingEditorRepositoryImpl({
    required ImageGallerySaverDatasource imageGallerySaverDatasource,
    required ImagePickerDatasource imagePickerDs,
    required DrawingEditorFirestoreDatasource dEFirestoreDs,
    required DrawingEditorStorageDatasource dEStorageDs,
  }) : _imageGallerySaverDatasource = imageGallerySaverDatasource,
       _imagePickerDs = imagePickerDs,
       _dEFirestoreDs = dEFirestoreDs,
       _dEStorageDs = dEStorageDs;

  @override
  Future<void> saveDrawing({
    required String authorId,
    required String title,
    required Uint8List drawingBytes,
  }) async {
    final drawingUrl = await _dEStorageDs.uploadDrawing(drawingBytes);
    await _dEFirestoreDs.addDrawingMetadata(
      drawingUrl: drawingUrl,
      title: title,
      authorId: authorId,
    );
  }

  @override
  Future<void> exportDrawing({required Uint8List? drawingBytes}) async {
    await _imageGallerySaverDatasource.saveImage(drawingBytes);
  }

  @override
  Future<Uint8List?> loadBackgroundImage() async {
    final file = await _imagePickerDs.pickImage();
    return file?.readAsBytes();
  }

  @override
  Future<void> updateDrawing({
    required DrawingEntity drawing,
    required Uint8List drawingBytes,
    required String title,
  }) async {
    try {
      final drawingUrl = await _dEStorageDs.updateDrawing(
        drawingBytes,
        drawing.imageUrl,
      );
      await _dEFirestoreDs.updateDrawingMetadata(
        id: drawing.id,
        title: title,
        drawingUrl: drawingUrl,
      );
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
