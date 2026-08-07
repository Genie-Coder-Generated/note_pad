import 'package:auth/auth.dart';
import 'package:auth/data/fire_store_data_sources/i_data_sources/i_user_account_service_fire_store_data_source.dart';
import 'package:auth/data/mapper/user_account_mapper_extension.dart';
import 'package:auth/data/models/user_account_model.dart';
import 'package:auth/domain/entities/sign_up_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';

class AuthRepositoryFirebaseAuthDataSourceImpl extends IAuthRepository {
  AuthRepositoryFirebaseAuthDataSourceImpl({
    required this.iAuthServiceFirebaseAuthDataSource,
    required this.iAuthUserUpdateServiceFirebaseAuthDataSource,
    required this.iUserAccountServiceFireStoreDataSource,
  });

  final IAuthServiceFirebaseAuthDataSource iAuthServiceFirebaseAuthDataSource;
  final IAuthUserUpdateServiceFirebaseAuthDataSource
  iAuthUserUpdateServiceFirebaseAuthDataSource;

  final IUserAccountServiceFireStoreDataSource
  iUserAccountServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, bool>> logOutAccount() async {
    try {
      bool isLogOut = await iAuthServiceFirebaseAuthDataSource.signOut();
      return Right(isLogOut);
    } catch (e) {
      // Handle errors here
      return const Left<IFailure, bool>(
        AuthFailure(AuthFailureType.userNotFound),
      );
    }
  }

  @override
  Future<Either<IFailure, CurrentUserEntity>> signInAccount(
    LoginEntity loginEntity,
  ) async {
    try {
      final CurrentUserEntity? currentUser =
          await iAuthServiceFirebaseAuthDataSource.signInWithEmailAndPassword(
            email: loginEntity.email,
            password: loginEntity.password,
          );

      if (currentUser == null) {
        return const Left<IFailure, CurrentUserEntity>(
          AuthFailure(AuthFailureType.userNotFound),
        );
      }

      return Right(currentUser);
    } catch (e) {
      // Handle errors here
      return const Left<IFailure, CurrentUserEntity>(
        AuthFailure(AuthFailureType.permissionDenied),
      );
    }
  }

  @override
  Future<Either<IFailure, CurrentUserEntity>> signUpAccount(
    SignUpEntity signUpEntity,
  ) async {
    try {
      final CurrentUserEntity? currentUser =
          await iAuthServiceFirebaseAuthDataSource.signUpWithEmailAndPassword(
            email: signUpEntity.email,
            password: signUpEntity.password,
          );

      if (currentUser == null) {
        return const Left<IFailure, CurrentUserEntity>(
          AuthFailure(AuthFailureType.emailAlreadyInUse),
        );
      }

      await iAuthUserUpdateServiceFirebaseAuthDataSource.updateUserName(
        name: signUpEntity.name,
      );

      // Store User Info to Fire Store DB
      final UserAccountModel user = currentUser
          .copyWith(name: signUpEntity.name)
          .toUserAccountModel();

      final String? uid = await iUserAccountServiceFireStoreDataSource
          .setUserAccount(user: user);

      if (uid == null) {
        return const Left<DbFailure, CurrentUserEntity>(
          DbFailure(DbFailureType.referenceNotExist),
        );
      }

      debugPrint(
        'AuthRepositoryFirebaseAuthDataSourceImpl | signUpAccount | uid: $uid',
      );

      return Right(currentUser);
    } catch (e) {
      // Handle errors here
      return const Left<IFailure, CurrentUserEntity>(
        AuthFailure(AuthFailureType.permissionDenied),
      );
    }
  }
}
