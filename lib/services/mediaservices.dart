import 'package:app_week_8/models/mediamodel.dart';
import 'package:image_picker/image_picker.dart';

class MediaService {
  final ImagePicker _picker = ImagePicker();

  Future<MediaFile?> pickImageGallery() async {
    final file = await _picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      return MediaFile(path: file.path, type: MediaType.image);
    }
    return null;
  }

  Future<MediaFile?> captureImage() async {
    final file = await _picker.pickImage(source: ImageSource.camera);
    if (file != null) {
      return MediaFile(path: file.path, type: MediaType.image);
    }
    return null;
  }

  Future<MediaFile?> pickVideoGallery() async {
    final file = await _picker.pickVideo(source: ImageSource.gallery);
    if (file != null) {
      return MediaFile(path: file.path, type: MediaType.video);
    }
    return null;
  }

  Future<MediaFile?> captureVideo() async {
    final file = await _picker.pickVideo(source: ImageSource.camera);
    if (file != null) {
      return MediaFile(path: file.path, type: MediaType.video);
    }
    return null;
  }
}