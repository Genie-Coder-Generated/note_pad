import 'package:flutter/material.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/views/widgets/user_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class UserDetailsListBuilder extends StatelessWidget {
  const UserDetailsListBuilder({super.key, required this.users});

  final List<UserEntity> users;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<UserEntity>(
      child: Column(
        children: users
            .map((UserEntity user) => UserDetailsListItem(user: user))
            .toList(),
      ),
    );
  }
}
