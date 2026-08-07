import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:user/applications/data/models/user_image_data.dart';
import 'package:user/data/data_sources/fire_storage_data_sources/i_data_sources/i_user_image_service.dart';
import 'package:user/data/data_sources/fire_store_data_sources/i_data_sources/i_user_service_fire_store_data_source.dart';
import 'package:user/data/models/user_model.dart';
import 'package:user/domain/repositories/i_repositories/i_user_image_repository.dart';

class UserImageRepositoryFireStorageDataSourceImpl
    extends IUserImageRepository {
  UserImageRepositoryFireStorageDataSourceImpl({
    required this.iUserImageService,
    required this.iUserServiceFireStoreDataSource,
  });

  final IUserImageService iUserImageService;
  final IUserServiceFireStoreDataSource iUserServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadUserImage(
      UserImageData userImageData) async {
    try {
      final XFile pickedFile = userImageData.pickedFile;

      final String? userId = userImageData.userId;
      final void Function(double progress)? onProgress =
          userImageData.onProgress;

      debugPrint(
          'UserImageRepositoryFireStorageDataSourceImpl | uploadUserImage | userId:$userId');

      String? imgUrl = await iUserImageService.uploadUserImage(
        pickedFile: pickedFile,
        fileName: userId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      UserModel userModel = UserModel(
        uid: userId,
      );

      bool isUpdated = await iUserServiceFireStoreDataSource.updateUser(
        user: userModel,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'UserImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteUserImage(String imgUrl) async {
    try {
      bool isDeleted = await iUserImageService.deleteUserImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'UserImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
