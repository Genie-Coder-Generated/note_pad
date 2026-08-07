import 'package:auth/auth.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';

abstract class IAuthStateRepositoryFirebaseAuthDataSource {
  Future<Either<IFailure, CurrentUserEntity>> getCurrentAuthUser();

  Option<Stream<CurrentUserEntity?>> checkAuthStateChanges();
}
