import 'package:app_constants/app_constants.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/common/screens/auth_view_screen.dart';
import 'package:auth/views/reset_password/widgets/reset_password_form.dart';
import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:auth/constants/auth_router_path_const.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthViewScreen(
      title: AuthTxtConst.welcomeBack,
      desc: AuthTxtConst.resetYourPassword,
      imgPath: AssetImageConst.login,
      middleChild: const ResetPasswordForm(),
      txtBtnTxt: AuthTxtConst.goBack,
      onPressedBackRouterBtn: () =>
          navigator.pushReplacementNamed(AuthRouterPathConst.signInPageRoute),
    );
  }
}
