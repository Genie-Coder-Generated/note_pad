import 'package:auth/view_models/phone_verification_cubit/otp_timer_cubit/otp_timer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'otp_resend_button.dart';

class OtpResendBtnTimer extends StatelessWidget {
  const OtpResendBtnTimer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OtpTimerCubit, OtpTimerState>(
        buildWhen: (current, previous) =>
            current != previous ||
            (current.props != previous.props && current is OtpTimerRunning),
        builder: (BuildContext context, otpTimer) {
          if (otpTimer is OtpTimerRunning) {
            int timeLeftInSeconds = otpTimer.timeLeftInSeconds;
            debugPrint(
                'OtpResendBtnTimer | build | timeLeftInSeconds: $timeLeftInSeconds');
            return Text('Resend OTP in $timeLeftInSeconds seconds');
          }
          return const OtpResendButton();
        });
  }
}
