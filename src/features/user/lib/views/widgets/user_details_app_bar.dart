import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:user/constants/user_txt_const.dart';

import 'user_details_app_bar_action_list.dart';

class UserDetailsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UserDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: UserTxtConst.userDetails,
      actions: userDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
