import 'package:auth/domain/entities/password_entity.dart';
import 'package:auth/domain/repositories/i_repositories/i_password_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';

class ChangePassword extends IEitherUseCase<bool, PasswordEntity> {
  final IPasswordRepository _iPasswordResetRepository;

  ChangePassword(this._iPasswordResetRepository);

  @override
  Future<Either<IFailure, bool>> call(PasswordEntity params) async =>
      _iPasswordResetRepository.changePassword(params);
}
