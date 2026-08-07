import 'package:auth/domain/entities/current_user_entity.dart';
import 'package:auth/domain/entities/sign_up_entity.dart';
import 'package:auth/domain/repositories/i_repositories/i_auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';


class SignUpAccount extends IEitherUseCase<CurrentUserEntity, SignUpEntity> {
  final IAuthRepository _iAuthRepository;

  SignUpAccount(this._iAuthRepository);

  @override
  Future<Either<IFailure, CurrentUserEntity>> call(SignUpEntity params) async =>
      _iAuthRepository.signUpAccount(params);
}
