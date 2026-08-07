import 'package:app_constants/app_constants.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/common/screens/auth_view_screen.dart';
import 'package:auth/views/common/widgets/success_msg_view.dart';
import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:router/constants/router_path_const.dart';

class PasswordResetSuccessScreen extends StatelessWidget {
  const PasswordResetSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthViewScreen(
      title: AuthTxtConst.welcomeBack,
      desc: AuthTxtConst.resetYourPassword,
      imgPath: AssetImageConst.login,
      middleChild:
          const SuccessMsgView(title: AuthTxtConst.passwordChangedSuccessfully),
      onPressedBackRouterBtn: () =>
          navigator.pushReplacementNamed(RouterPathConst.homePageRoute),
      txtBtnTitle: AuthTxtConst.goToHome,
    );
  }
}
