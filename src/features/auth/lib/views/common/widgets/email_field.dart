import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/email_bloc/email_bloc.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:text_field_builder/text_field_builder.dart';

class EmailFieldStreamBuilder extends StatelessWidget {
  const EmailFieldStreamBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final EmailBloc emailBloc = context.read<EmailBloc>();
    return StreamBuilder<String?>(
      stream: emailBloc.emailStream,
      builder: (BuildContext context, AsyncSnapshot<String?> snap) {
        return AppTextFormField(
          textController: emailBloc.emailFieldController,
          labelText: AuthTxtConst.emailAddress,
          prefixIcon: Icons.email,
          keyboardType: TextInputType.emailAddress,
          errorMsg: snap.hasError ? snap.error.toString() : null,
          validator: emailBloc.onChangedEmail,
          onChanged: emailBloc.onChangedEmail,
        );
      },
    );
  }
}
