import 'package:cross_file/cross_file.dart';
import 'package:user/applications/data/models/user_delete_image.dart';
import 'package:user/applications/data/models/user_image_data.dart';

import 'package:user/applications/data/models/user_delete_data.dart';
import 'package:user/applications/data/models/user_form_data.dart';
import 'package:user/domain/entities/user_entity.dart';

abstract class IUserDataBuilder {
  /// Builds form data for saving or updating
  UserFormData? buildFormData({
    required UserEntity? userEntity,
    XFile? pickedFile,
  });

  /// Builds delete request data
  UserDeleteData? buildDeleteData({
    required String? userId,
    String? imgUrl,
  });

  /// Builds image upload request data
  UserImageData? buildImageData({
    required String? userId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  UserDeleteImage? buildDeleteImage({
    required String? userId,
    String? imgUrl,
  });
}
