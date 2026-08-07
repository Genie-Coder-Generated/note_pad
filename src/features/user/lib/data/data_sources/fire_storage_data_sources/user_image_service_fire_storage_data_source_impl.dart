import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:user/constants/user_fire_storage_path_const.dart';
import 'package:user/constants/user_txt_const.dart';
import 'package:user/data/data_sources/fire_storage_data_sources/i_data_sources/i_user_image_service.dart';

class UserImageServiceFireStorageDataSourceImpl implements IUserImageService {
  UserImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadUserImage({
    String? fileName,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath = UserFireStoragePathConst.userCollection;

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: UserTxtConst.userImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'UserImageServiceFireStorageDataSourceImpl | uploadUserImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteUserImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl, successTxt: UserTxtConst.userDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'UserImageServiceFireStorageDataSourceImpl | deleteUserImage | Error: $e');
      return false;
    }
  }
}
