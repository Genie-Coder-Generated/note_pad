import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/email_verification_cubit/email_verification_link/email_verification_link_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';

class EmailVerificationLinkSendButton extends StatelessWidget {
  const EmailVerificationLinkSendButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppTxtBtn(
      onPressed: () => context
          .read<EmailVerificationLinkCubit>()
          .sendEmailVerificationLink(),
      title: AuthTxtConst.emailVerificationLink,
      btnText: AuthTxtConst.resend,
    );
  }
}
