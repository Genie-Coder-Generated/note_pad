import 'package:cross_file/cross_file.dart';
import 'package:user/applications/data/builders/i_builder/i_user_data_builder.dart';
import 'package:user/applications/managers/user_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class UserImageStateManager {
  UserImageStateManager({
    required this.userImageManager,
    required this.userDataBuilder,
  });

  final UserImageManager userImageManager;
  final IUserDataBuilder userDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? userId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = userDataBuilder.buildImageData(
      userId: userId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await userImageManager.uploadImage(
        userImageData: imageData,
        onSuccess: (imgUrl) => cubit?.finishUpload(imageUrl: imgUrl),
        onFailure: (errorMessage) => cubit?.failUpload(error: errorMessage),
      );
    } catch (e) {
      cubit?.failUpload(error: e.toString());
    }
  }

  /// Deletes a single image field reference safely
  Future<void> deleteImage({
    required String? imgUrl,
    ImageFieldCubit? cubit,
  }) async {
    if (imgUrl == null) return;

    cubit?.startDelete();

    try {
      await userImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
