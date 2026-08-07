import 'package:app_style/app_style.dart';
import 'package:auth/views/sign_out/widgets/logout_builder_listener.dart';
import 'package:drawer/constants/drawer_router_path_const.dart';
import 'package:drawer/constants/drawer_txt_const.dart';
import 'package:drawer/views/widgets/menu_item.dart';
import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:reusable_app_bar/reusable_app_bar.dart';


import '../widgets/avatar_view.dart';

class UserProfileSettingScreen extends StatelessWidget {
  const UserProfileSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NormalAppBar(title: DrawerTxtConst.user),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // User Profile info
            const AvatarView(),

            const SizedBox(height: 20),
            // User Profile Menu
            MenuItem(
              title: DrawerTxtConst.userSetting,
              icon: Icons.group_outlined,
              onTap: () => navigator.pushNamed(
                DrawerRouterPathConst.userProfileSettingRoute,
              ),
            ),
            MenuItem(
              title: DrawerTxtConst.userSecuritySetting,
              icon: Icons.admin_panel_settings_outlined,
              onTap: () => navigator.pushNamed(
                DrawerRouterPathConst.userSecuritySettingRoute,
              ),
            ),
            LogoutBuilder(
              iconColor: Colors.grey,
              textStyle: AppTextStyles.titleSmLight,
            ),
          ],
        ),
      ),
    );
  }
}
