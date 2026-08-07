import 'package:cross_file/cross_file.dart';

abstract class IUserImageService {
  Future<String?> uploadUserImage({
    String? fileName,
    required XFile pickedFile,
    void Function(double progress)? onProgress,
  });

  Future<bool> deleteUserImage({required String imgUrl});
}
