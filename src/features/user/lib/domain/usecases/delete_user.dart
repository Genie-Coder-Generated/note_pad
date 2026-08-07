import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:user/applications/data/models/user_delete_data.dart';
import 'package:user/domain/repositories/i_repositories/i_user_repository.dart';

class DeleteUser implements IEitherUseCase<bool, UserDeleteData> {
  final IUserRepository _iUserRepository;

  DeleteUser(this._iUserRepository);

  @override
  Future<Either<IFailure, bool>> call(UserDeleteData params) async =>
      _iUserRepository.deleteUser(params);
}
