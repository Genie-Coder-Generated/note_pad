import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:user/applications/data/models/user_form_data.dart';
import 'package:user/domain/repositories/i_repositories/i_user_repository.dart';

class UpdateUser implements IEitherUseCase<bool, UserFormData> {
  final IUserRepository _iUserRepository;

  UpdateUser(this._iUserRepository);

  @override
  Future<Either<IFailure, bool>> call(UserFormData params) async =>
      _iUserRepository.updateUser(params);
}
