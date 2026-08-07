import 'package:auth/constants/auth_image_path.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/common/screens/auth_view_screen.dart';
import 'package:auth/views/phone_verification/widgets/otp_input_form.dart';
import 'package:flutter/material.dart';

class OtpInputScreen extends StatelessWidget {
  const OtpInputScreen({super.key, required this.mobile});

  final String mobile;

  @override
  Widget build(BuildContext context) {
    return AuthViewScreen(
      title: AuthTxtConst.phoneNumberVerification,
      desc: '${AuthTxtConst.enterTheCodeSentTo}: $mobile',
      imgPath: AuthImagePath.otpGifImagePath,
      middleChild: const OtpInputForm(),
    );
  }
}
