import 'package:auth/auth.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/common/widgets/confirm_password_field_stream_builder.dart';
import 'package:auth/views/reset_password/widgets/reset_password_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:text_field_builder/text_field_builder.dart';

class ResetPasswordForm extends StatelessWidget {
  const ResetPasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: Column(
        spacing: 12,
        children: [
          //  Old Password
          NormalPasswordFieldStreamBuilder(
            labelText: AuthTxtConst.oldPassword,
            stream: context.read<PasswordChangerBloc>().oldPasswordStream,
            textController: context
                .read<PasswordChangerBloc>()
                .oldPasswordBloc
                .passwordFieldController,
            onChanged: context
                .read<PasswordChangerBloc>()
                .oldPasswordBloc
                .onChangedPassword,
            validator: context
                .read<PasswordChangerBloc>()
                .oldPasswordBloc
                .onChangedPassword,
          ),

          // New Password
          NormalPasswordFieldStreamBuilder(
            labelText: AuthTxtConst.newPassword,
            stream: context.read<PasswordChangerBloc>().newPasswordStream,
            textController: context
                .read<PasswordChangerBloc>()
                .newPasswordBloc
                .passwordFieldController,
            onChanged: context
                .read<PasswordChangerBloc>()
                .newPasswordBloc
                .onChangedPassword,
            validator: context
                .read<PasswordChangerBloc>()
                .newPasswordBloc
                .onChangedPassword,
          ),
          // const PasswordFieldStreamBuilder(labelText: AuthTxtConst.newPassword),

          // Confirm Password
          const ConfirmPasswordFieldStreamBuilder(),
          ResetPasswordButton(formKey: formKey),
        ],
      ),
    );
  }
}
