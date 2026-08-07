import 'package:app_constants/app_constants.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/common/screens/auth_view_screen.dart';
import 'package:auth/views/sign_in/widgets/sign_in_form.dart';
import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:auth/constants/auth_router_path_const.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthViewScreen(
      title: AuthTxtConst.welcomeBack,
      desc: AuthTxtConst.loginYourAccount,
      imgPath: AssetImageConst.login,
      middleChild: const SignInForm(),
      txtBtnTxt: AuthTxtConst.iAmANewUser,
      txtBtnTitle: AuthTxtConst.signUp,
      onPressedBackRouterBtn: () =>
          navigator.pushReplacementNamed(AuthRouterPathConst.signUpPageRoute),
    );
  }
}
