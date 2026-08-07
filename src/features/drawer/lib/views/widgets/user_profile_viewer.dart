import 'package:drawer/constants/drawer_router_path_const.dart';
import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';

import 'drawer_user_info.dart';

class UserProfileViewer extends StatelessWidget {
  const UserProfileViewer({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => navigator.pushNamed(
        DrawerRouterPathConst.userProfileSettingRoute,
      ),
      child: const DrawerUserInfo(),
    );
  }
}
