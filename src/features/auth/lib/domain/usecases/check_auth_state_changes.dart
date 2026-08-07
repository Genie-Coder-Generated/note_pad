import 'package:auth/auth.dart';
import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';

class CheckAuthStateChanges
    extends IOptionStreamUseCase<CurrentUserEntity?, NoParams> {
  final IAuthStateRepositoryFirebaseAuthDataSource _iAuthUserRepository;

  CheckAuthStateChanges(this._iAuthUserRepository);

  @override
  Option<Stream<CurrentUserEntity?>> call(NoParams params) =>
      _iAuthUserRepository.checkAuthStateChanges();
}
