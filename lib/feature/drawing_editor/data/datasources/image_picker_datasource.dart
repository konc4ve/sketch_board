import 'package:image_picker/image_picker.dart';

abstract interface class ImagePickerDatasource {
  Future<XFile?> pickImage();
}

class ImagePickerDatasourceImpl implements ImagePickerDatasource {
  final ImagePicker _picker;
  ImagePickerDatasourceImpl({required ImagePicker picker}) : _picker = picker;

  @override
  Future<XFile?> pickImage() async {
    return await _picker.pickImage(source: ImageSource.gallery);
  }
}
