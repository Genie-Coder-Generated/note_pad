import 'package:flutter/material.dart';
import 'package:app_style/app_style.dart';

import 'package:theme_setting/views/widgets/theme_switch_toggle_button.dart';

import 'package:auth/views/sign_out/widgets/logout_builder_listener.dart';

class AppDrawerFooter extends StatelessWidget {
  const AppDrawerFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        children: [
          const Divider(color: Colors.black12),
          const ThemeSwitchToggleButton(
            enabledIconColor: Colors.white,
            disabledIconColor: Colors.white70,
            labelColor: Colors.white,
            activeThumbColor: Colors.white,
            inactiveThumbColor: Colors.white,
          ),
          LogoutBuilder(
            iconColor: Colors.white,
            textStyle: AppTextStyles.titleSmLight.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
