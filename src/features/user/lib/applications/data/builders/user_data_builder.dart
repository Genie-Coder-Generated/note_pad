import 'package:cross_file/cross_file.dart';
import 'package:user/applications/data/models/user_delete_image.dart';
import 'package:user/applications/data/models/user_image_data.dart';

import 'package:user/applications/data/models/user_delete_data.dart';
import 'package:user/applications/data/models/user_form_data.dart';
import 'package:user/domain/entities/user_entity.dart';

import 'i_builder/i_user_data_builder.dart';

class UserDataBuilder implements IUserDataBuilder {
  const UserDataBuilder();

  @override
  UserFormData? buildFormData({
    required UserEntity? userEntity,
    XFile? pickedFile,
  }) {
    if (userEntity == null) {
      return null;
    }

    return UserFormData(
      userEntity: userEntity,
      pickedFile: pickedFile,
    );
  }

  @override
  UserDeleteData? buildDeleteData({
    required String? userId,
    String? imgUrl,
  }) {
    if (userId == null) {
      return null;
    }

    return UserDeleteData(
      userId: userId,
      imgUrl: imgUrl,
    );
  }

  @override
  UserImageData? buildImageData({
    required String? userId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  }) {
    if (userId == null || pickedFile == null) {
      return null;
    }

    return UserImageData(
      userId: userId,
      pickedFile: pickedFile,
      onProgress: onProgress,
    );
  }

  @override
  UserDeleteImage? buildDeleteImage({
    required String? userId,
    String? imgUrl,
  }) {
    if (userId == null) {
      return null;
    }

    return UserDeleteImage(
      userId: userId,
      imgUrl: imgUrl,
    );
  }
}
