import 'package:user/data/models/user_model.dart';
import 'package:user/domain/entities/user_entity.dart';

extension UserModelToEntity on UserModel {
  UserEntity toEntity() {
    return UserEntity(
        uid: uid,
        profilePic: profilePic,
        name: name,
        email: email,
        mobile: mobile,
        createdAt: createdAt,
        bio: bio);
  }
}

extension UserEntityToModel on UserEntity {
  UserModel toModel() {
    return UserModel(
        uid: uid,
        profilePic: profilePic,
        name: name,
        email: email,
        mobile: mobile,
        createdAt: createdAt,
        bio: bio);
  }
}
