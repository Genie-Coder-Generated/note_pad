import 'package:auth/views/common/widgets/confirm_password_field_stream_builder.dart';
import 'package:auth/views/common/widgets/email_field.dart';
import 'package:auth/views/common/widgets/name_field.dart';
import 'package:auth/views/common/widgets/password_field_stream_builder.dart';
import 'package:auth/views/sign_up/widgets/sign_up_button.dart';
import 'package:flutter/material.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: Column(
        spacing: 12,
        children: [
          const NameFieldStreamBuilder(),
          const EmailFieldStreamBuilder(),
          
          const PasswordFieldStreamBuilder(),
          const ConfirmPasswordFieldStreamBuilder(),
          SignUpButton(formKey: formKey),
        ],
      ),
    );
  }
}
