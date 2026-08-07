import 'package:auth/domain/entities/current_user_entity.dart';
import 'package:user/data/models/user_model.dart';

class UserModelFactory {
  const UserModelFactory._(); // Private constructor to prevent instantiation

  static UserModel createFromCurrentUser(
    CurrentUserEntity currentUser,
  ) => UserModel(
    uid: currentUser.uid,
    name: currentUser.name,
    email: currentUser.email,
    mobile: currentUser.mobile,
  );
}
