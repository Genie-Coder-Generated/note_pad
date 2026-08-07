import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/phone_verification_cubit/phone_verification_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_style/app_style.dart';

class OtpResendButton extends StatelessWidget {
  const OtpResendButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(AuthTxtConst.resendOtpCode,
            style: AppTextStyles.subtitle),
        TextButton(
          onPressed: () => context.read<PhoneVerificationCubit>().sendOtpCode(),
          child: Text(
            AuthTxtConst.resend,
            style: AppTextStyles.titleSmLight.copyWith(
              color: Colors.blue,
              decoration: TextDecoration.underline,
              decorationThickness: 2,
            ),
          ),
        )
      ],
    );
  }
}
