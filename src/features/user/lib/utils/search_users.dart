import 'package:user/domain/entities/user_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<UserEntity> searchUsers({
  required List<UserEntity> allUsers,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allUsers;
  }

  return allUsers.filter([
    (user) => user.uid,
    (user) => user.profilePic,
    (user) => user.name,
    (user) => user.email,
    (user) => user.mobile,
    (user) => user.bio,
  ], query);
}
