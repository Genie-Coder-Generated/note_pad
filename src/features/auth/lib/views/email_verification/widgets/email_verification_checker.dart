import 'package:auth/views/email_verification/widgets/check_email_verification_button.dart';
import 'package:auth/views/email_verification/widgets/email_verification_link_send_button.dart';
import 'package:flutter/material.dart';

class EmailVerificationChecker extends StatelessWidget {
  const EmailVerificationChecker({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        CheckEmailVerificationButton(),
        EmailVerificationLinkSendButton(),
      ],
    );
  }
}
