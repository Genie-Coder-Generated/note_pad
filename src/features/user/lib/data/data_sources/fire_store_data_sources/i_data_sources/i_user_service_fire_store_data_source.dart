import 'package:user/data/models/user_model.dart';
import 'package:user/domain/entities/user_entity.dart';

abstract class IUserServiceFireStoreDataSource {
  Future<String?> saveUser({
    required UserModel user,
  });

  Future<bool> updateUser({
    required UserModel user,
  });

  Future<bool> deleteUser({
    required String userId,
  });

  Future<UserEntity?> getUser({
    required String userId,
  });

  Stream<List<UserEntity>>? getStreamAllUsers();
}
