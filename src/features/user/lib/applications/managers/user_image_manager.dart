import 'package:user/applications/data/models/user_image_data.dart';
import 'package:user/constants/user_txt_const.dart';
import 'package:user/domain/usecases/delete_user_image.dart';
import 'package:user/domain/usecases/upload_user_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class UserImageManager {
  final DeleteUserImage deleteUserImage;
  final UploadUserImage uploadUserImage;

  UserImageManager({
    required this.uploadUserImage,
    required this.deleteUserImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required UserImageData userImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadUserImage(userImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: UserTxtConst.userImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteUserImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
