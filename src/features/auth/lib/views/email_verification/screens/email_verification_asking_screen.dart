import 'package:app_constants/app_constants.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/common/screens/auth_view_screen.dart';
import 'package:auth/views/email_verification/widgets/email_verification_checker.dart';
import 'package:auth/views/email_verification/widgets/log_out_float_button.dart';
import 'package:flutter/material.dart';

class EmailVerificationAskingScreen extends StatelessWidget {
  const EmailVerificationAskingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthViewScreen(
      title: AuthTxtConst.verifyEmail,
      desc: AuthTxtConst.plzClickOnTheVerificationUrlInYourEmail,
      imgPath: AssetImageConst.login,
      middleChild: EmailVerificationChecker(),
      floatingActionButton: LogOutFloatButton(),
    );
  }
}
