import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:user/applications/data/models/user_form_data.dart';
import 'package:user/applications/data/models/user_delete_data.dart';
import 'package:user/applications/data/models/user_list_query.dart';
import 'package:user/applications/data/models/user_query.dart';
import 'package:user/data/data_sources/fire_store_data_sources/i_data_sources/i_user_service_fire_store_data_source.dart';

import '../../data/models/user_model.dart';
import '../entities/user_entity.dart';
import 'i_repositories/i_user_repository.dart';

class UserRepositoryFireStoreDataSourceImpl implements IUserRepository {
  UserRepositoryFireStoreDataSourceImpl(
      {required this.iUserServiceFireStoreDataSource});

  final IUserServiceFireStoreDataSource iUserServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveUser(UserFormData userFormData) async {
    try {
      UserEntity userEntity = userFormData.userEntity;
      final UserModel userModel = UserModel.fromJson(userEntity.toJson());

      final String? userId = await iUserServiceFireStoreDataSource.saveUser(
        user: userModel,
      );

      if (userId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(userId);
    } catch (e) {
      debugPrint(
          'UserRepositoryFireStoreDataSourceImpl | saveUser | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateUser(UserFormData userFormData) async {
    try {
      UserEntity userEntity = userFormData.userEntity;
      final UserModel userModel = UserModel.fromJson(userEntity.toJson());

      bool isUpdated = await iUserServiceFireStoreDataSource.updateUser(
        user: userModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'UserRepositoryFireStoreDataSourceImpl | updateUser | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteUser(
      UserDeleteData userDeleteData) async {
    try {
      String userId = userDeleteData.userId;

      bool hasDeleted = await iUserServiceFireStoreDataSource.deleteUser(
        userId: userId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'UserRepositoryFireStoreDataSourceImpl | deleteUser | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, UserEntity>> getUser(UserQuery userQuery) async {
    try {
      final String? userId = userQuery.userId;

      if (userId == null) {
        return const Left<FireStoreDbFailure, UserEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final UserEntity? user = await iUserServiceFireStoreDataSource.getUser(
        userId: userId,
      );

      if (user == null) {
        return const Left<DbFailure, UserEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, UserEntity>(user);
    } catch (e) {
      debugPrint('UserRepositoryFireStoreDataSourceImpl | getUser | error: $e');
      return const Left<DbFailure, UserEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<UserEntity>>> getStreamAllUsers(
      UserListQuery userListQuery) {
    try {
      return optionOf<Stream<List<UserEntity>>>(
          iUserServiceFireStoreDataSource.getStreamAllUsers());
    } catch (e) {
      debugPrint(
          'UserRepositoryFireStoreDataSourceImpl | getStreamAllUsers | error: $e');
      return none();
    }
  }
}
