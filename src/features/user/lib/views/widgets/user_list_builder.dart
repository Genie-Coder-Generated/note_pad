import 'package:flutter/material.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:user/views/widgets/user_list_item.dart';

class UserListBuilder extends StatelessWidget {
  const UserListBuilder({super.key, required this.users});

  final List<UserEntity> users;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<UserEntity>(
      listData: users,
      child: (UserEntity user) => UserListItem(user: user),
    );
  }
}
