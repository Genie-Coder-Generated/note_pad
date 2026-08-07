import 'package:auth/auth.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';

class GetCurrentAuthUser extends IEitherUseCase<CurrentUserEntity, NoParams> {
  final IAuthStateRepositoryFirebaseAuthDataSource _iAuthUserRepository;

  GetCurrentAuthUser(this._iAuthUserRepository);

  @override
  Future<Either<IFailure, CurrentUserEntity>> call(NoParams params) async =>
      _iAuthUserRepository.getCurrentAuthUser();
}
