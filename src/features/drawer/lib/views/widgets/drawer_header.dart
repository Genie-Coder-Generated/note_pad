import 'package:flutter/material.dart';

import 'package:drawer/views/widgets/user_profile_viewer.dart';

class AppDrawerHeader extends StatelessWidget {
  const AppDrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return DrawerHeader(
      padding: EdgeInsetsGeometry.only(top: 24.0, left: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          UserProfileViewer(),
        ],
      ),
    );
  }
}
