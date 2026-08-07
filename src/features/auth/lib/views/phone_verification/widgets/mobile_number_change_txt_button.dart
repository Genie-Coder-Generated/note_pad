import 'package:auth/constants/auth_router_path_const.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_icon/reusable_icon.dart';

class MobileNumberChangeTxtButton extends StatelessWidget {
  const MobileNumberChangeTxtButton({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => navigator.pushReplacementNamed(
          AuthRouterPathConst.mobileNumberInputPageRoute),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const AppIcon(Icons.phonelink_erase_rounded, size: 20),
          Text(AuthTxtConst.changeMobileNumber,
              style: AppTextStyles.subtitleBold)
        ],
      ),
    );
  }
}
