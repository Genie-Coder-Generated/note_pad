import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:user/domain/repositories/i_repositories/i_user_image_repository.dart';

class DeleteUserImage extends IEitherUseCase<bool, String> {
  final IUserImageRepository _iUserImageRepository;

  DeleteUserImage(this._iUserImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iUserImageRepository.deleteUserImage(params);
}
