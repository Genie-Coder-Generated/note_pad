import 'package:app_constants/app_constants.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/common/screens/auth_view_screen.dart';
import 'package:auth/views/email_verification/widgets/email_verification_input_form.dart';
import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:auth/constants/auth_router_path_const.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthViewScreen(
      title: AuthTxtConst.welcomeBack,
      desc: AuthTxtConst.resetYourPassword,
      imgPath: AssetImageConst.login,
      middleChild: const EmailVerificationInputForm(),
      txtBtnTxt: AuthTxtConst.goBack,
      txtBtnTitle: AuthTxtConst.signIn,
      onPressedBackRouterBtn: () =>
          navigator.pushReplacementNamed(AuthRouterPathConst.signInPageRoute),
    );
  }
}
