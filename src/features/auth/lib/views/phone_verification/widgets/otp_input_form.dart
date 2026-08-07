import 'package:flutter/material.dart';

import 'mobile_number_change_txt_button.dart';
import 'otp_code_verify_btn.dart';
import 'otp_pin_field.dart';
import 'otp_resend_btn_timer.dart';

class OtpInputForm extends StatelessWidget {
  const OtpInputForm({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        OtpPinField(),
        OtpResendBtnTimer(),
        OtpCodeVerifyBtn(),
        SizedBox(height: 20),
        MobileNumberChangeTxtButton(),
      ],
    );
  }
}
