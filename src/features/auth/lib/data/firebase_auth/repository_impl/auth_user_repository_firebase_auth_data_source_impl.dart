import 'package:auth/auth.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';

class AuthStateRepositoryFirebaseAuthDataSourceImpl
    extends IAuthStateRepositoryFirebaseAuthDataSource {
  final ICurrentUserServiceFirebaseAuthDataSource
      iCurrentUserServiceFirebaseAuthDataSource;

  AuthStateRepositoryFirebaseAuthDataSourceImpl(
      {required this.iCurrentUserServiceFirebaseAuthDataSource});

  @override
  Option<Stream<CurrentUserEntity?>> checkAuthStateChanges() {
    try {
      return optionOf<Stream<CurrentUserEntity?>>(
          iCurrentUserServiceFirebaseAuthDataSource
              .onCurrentUserStateChanged());
    } catch (e) {
      debugPrint(
          'AuthUserRepositoryFirebaseAuthDataSourceImpl | checkAuthStateChanges | error: $e');
      return none();
    }
  }

  @override
  Future<Either<IFailure, CurrentUserEntity>> getCurrentAuthUser() async {
    try {
      CurrentUserEntity? currentUser =
          iCurrentUserServiceFirebaseAuthDataSource.currentUser;
      if (currentUser == null) {
        return const Left<IFailure, CurrentUserEntity>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      return Right(currentUser);
    } catch (e) {
      debugPrint(
          'AuthUserRepositoryFirebaseAuthDataSourceImpl | getCurrentAuthUser | error: $e');

      return const Left<IFailure, CurrentUserEntity>(
          AuthFailure(AuthFailureType.permissionDenied));
    }
  }
}
