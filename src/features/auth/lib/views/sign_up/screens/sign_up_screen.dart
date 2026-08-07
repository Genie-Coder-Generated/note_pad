import 'package:app_constants/app_constants.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/common/screens/auth_view_screen.dart';
import 'package:auth/views/sign_up/widgets/sign_up_form.dart';
import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:auth/constants/auth_router_path_const.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthViewScreen(
      title: AuthTxtConst.welcomeBack,
      desc: AuthTxtConst.signUpNewAccountWithYourDetails,
      imgPath: AssetImageConst.signup,
      middleChild: const SignUpForm(),
      txtBtnTxt: AuthTxtConst.alreadyHaveAccount,
      txtBtnTitle: AuthTxtConst.signIn,
      onPressedBackRouterBtn: () =>
          navigator.pushReplacementNamed(AuthRouterPathConst.signInPageRoute),
    );
  }
}
