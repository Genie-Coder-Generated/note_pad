import 'package:auth/auth.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/common/widgets/email_field.dart';
import 'package:auth/views/common/widgets/password_field_stream_builder.dart';
import 'package:auth/views/sign_in/widgets/sign_in_button.dart';
import 'package:flutter/material.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:reusable_button/reusable_button.dart';


class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        spacing: 12,
        children: [
          const EmailFieldStreamBuilder(),
          const PasswordFieldStreamBuilder(
              textInputAction: TextInputAction.done),
          AppTxtBtn(
            btnText: AuthTxtConst.forgotPassword,
            onPressed: () => navigator.pushReplacementNamed(
                AuthRouterPathConst.forgetPasswordRoute),
            btnTextColor: Colors.grey,
            mainAxisAlignment: MainAxisAlignment.end,
          ),
          SignInButton(formKey: formKey),
        ],
      ),
    );
  }
}
