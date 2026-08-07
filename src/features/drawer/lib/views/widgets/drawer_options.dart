import 'package:drawer/constants/drawer_txt_const.dart';
import 'package:drawer/views/widgets/drawer_item.dart';
import 'package:flutter/material.dart';
import 'package:drawer/constants/drawer_router_path_const.dart';
import 'package:app_style/app_text_styles.dart';

class AppDrawerOptions extends StatelessWidget {
  const AppDrawerOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: <Widget>[
          // Drawer options

          const Text(
            'My Notes',
            style: AppTextStyles.titleSmall,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.allNotes,
            icon: Icons.notes_rounded,
            route: DrawerRouterPathConst.allNotesRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.categories,
            icon: Icons.category_rounded,
            route: DrawerRouterPathConst.categoriesRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.favorites,
            icon: Icons.favorite_rounded,
            route: DrawerRouterPathConst.favoritesRoute,
          ),

          const Divider(),

          const Text(
            'User',
            style: AppTextStyles.titleSmall,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.myProfile,
            icon: Icons.person_rounded,
            route: DrawerRouterPathConst.myProfileRoute,
          ),

          const AppDrawerItem(
            title: DrawerTxtConst.settings,
            icon: Icons.settings_rounded,
            route: DrawerRouterPathConst.settingsRoute,
          ),
        ],
      ),
    );
  }
}
