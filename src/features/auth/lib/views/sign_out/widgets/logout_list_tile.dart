import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/sign_out/widgets/confirm_logout_dialog.dart';
import 'package:flutter/material.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_icon/app_icon.dart';


class LogoutListTile extends StatelessWidget {
  const LogoutListTile({super.key, this.iconColor, this.textStyle});

  final Color? iconColor;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () => showConfirmLogoutDialog(context),
      title: Text(AuthTxtConst.logout,
          style: textStyle ?? AppTextStyles.subtitle),
      leading: AppIcon(Icons.logout_outlined, color: iconColor ?? Colors.white),
    );
  }
}
