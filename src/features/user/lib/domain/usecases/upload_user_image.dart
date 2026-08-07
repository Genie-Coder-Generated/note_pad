import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:user/applications/data/models/user_image_data.dart';

import '../repositories/i_repositories/i_user_image_repository.dart';

class UploadUserImage extends IEitherUseCase<String, UserImageData> {
  final IUserImageRepository _iUserImageRepository;

  UploadUserImage(this._iUserImageRepository);

  @override
  Future<Either<IFailure, String>> call(UserImageData params) async =>
      _iUserImageRepository.uploadUserImage(params);
}
