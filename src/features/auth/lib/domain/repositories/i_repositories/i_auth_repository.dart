import 'package:auth/auth.dart';
import 'package:auth/domain/entities/sign_up_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';

abstract class IAuthRepository {
  Future<Either<IFailure, bool>> logOutAccount();

  Future<Either<IFailure, CurrentUserEntity>> signInAccount(
      LoginEntity loginEntity);

  Future<Either<IFailure, CurrentUserEntity>> signUpAccount(
      SignUpEntity signUpEntity);
}
