import 'package:auth/views/common/widgets/email_field.dart';
import 'package:auth/views/email_verification/widgets/email_verify_button.dart';
import 'package:flutter/material.dart';

class EmailVerificationInputForm extends StatelessWidget {
  const EmailVerificationInputForm({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return Form(
      child: Column(
        spacing: 12,
        children: [
          const EmailFieldStreamBuilder(),
          EmailVerifyButton(formKey: formKey),
        ],
      ),
    );
  }
}
