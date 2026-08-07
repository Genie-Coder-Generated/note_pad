import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:user/applications/data/models/user_form_data.dart';
import 'package:user/applications/data/models/user_delete_data.dart';
import 'package:user/applications/data/models/user_list_query.dart';
import 'package:user/applications/data/models/user_query.dart';

import '../../entities/user_entity.dart';

abstract class IUserRepository {
  Future<Either<IFailure, String>> saveUser(UserFormData userFormData);
  Future<Either<IFailure, bool>> updateUser(UserFormData userFormData);
  Future<Either<IFailure, bool>> deleteUser(UserDeleteData userDeleteData);
  Future<Either<IFailure, UserEntity>> getUser(UserQuery userQuery);

  Option<Stream<List<UserEntity>>> getStreamAllUsers(
      UserListQuery userListQuery);
}
