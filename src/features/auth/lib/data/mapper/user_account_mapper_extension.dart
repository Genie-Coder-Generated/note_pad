import 'package:auth/data/models/user_account_model.dart';
import 'package:auth/domain/entities/current_user_entity.dart';

extension CurrentUserEntityMapper on CurrentUserEntity {
  UserAccountModel toUserAccountModel() {
    return UserAccountModel(
      uid: uid,
      name: name,
      email: email,
      mobile: mobile,
      profilePic: avatarUrl,
      isEmailVerified: emailVerified,
      isMobileVerified: isPhoneVerified,
    );
  }
}

extension UserAccountModelMapper on UserAccountModel {
  CurrentUserEntity toCurrentUserEntity() {
    return CurrentUserEntity(
      uid: uid,
      name: name,
      email: email,
      mobile: mobile,
      avatarUrl: profilePic,
      emailVerified: isEmailVerified ?? false,
      isPhoneVerified: isMobileVerified ?? false,
    );
  }
}
