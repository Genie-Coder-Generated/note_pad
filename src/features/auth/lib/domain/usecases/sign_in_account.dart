import 'package:auth/auth.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';

class SignInAccount extends IEitherUseCase<CurrentUserEntity, LoginEntity> {
  final IAuthRepository _iAuthAccountRepository;

  SignInAccount(this._iAuthAccountRepository);

  @override
  Future<Either<IFailure, CurrentUserEntity>> call(LoginEntity params) async =>
      _iAuthAccountRepository.signInAccount(params);
}
