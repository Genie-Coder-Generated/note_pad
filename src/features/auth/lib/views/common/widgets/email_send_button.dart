import 'package:auth/auth.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/views/common/widgets/error_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:app_toast/app_toast.dart';

class EmailSendButton extends StatelessWidget {
  const EmailSendButton({
    super.key,
    required this.formKey,
    required this.isLoading,
    required this.onPressed,
    required this.title,
  });

  final GlobalKey<FormState> formKey;
  final bool isLoading;
  final void Function(String? email) onPressed;

  final String title;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String>(
        stream: context.read<EmailBloc>().emailStream,
        builder: (BuildContext context, AsyncSnapshot<String> emailSnap) {
          return Column(
            children: [
              AppButton(
                  title: title,
                  disableTouchWhenLoading: true,
                  loading: isLoading,
                  onPressed: emailSnap.hasError
                      ? null
                      : () {
                          final FormState? formState = formKey.currentState;
                          if (emailSnap.hasData &&
                              formState != null &&
                              formState.validate()) {
                            // submit button
                            onPressed(emailSnap.data);
                          } else {
                            // show error message
                            AppToast.showToast(
                                msg: AuthTxtConst.plzEnterYourValidEmail);
                          }
                        }),
              // display error text
              if (emailSnap.hasError) const ErrorView(),
            ],
          );
        });
  }
}
