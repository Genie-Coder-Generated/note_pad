import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:user/applications/data/models/user_image_data.dart';

abstract class IUserImageRepository {
  Future<Either<IFailure, String>> uploadUserImage(UserImageData userImageData);
  Future<Either<IFailure, bool>> deleteUserImage(String imgUrl);
}
