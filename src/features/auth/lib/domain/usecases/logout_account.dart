import 'package:auth/domain/repositories/i_repositories/i_auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';

class LogoutAccount extends IEitherUseCase<bool, NoParams> {
  final IAuthRepository _iAuthAccountRepository;

  LogoutAccount(this._iAuthAccountRepository);

  @override
  Future<Either<IFailure, bool>> call(NoParams params) async =>
      _iAuthAccountRepository.logOutAccount();
}
