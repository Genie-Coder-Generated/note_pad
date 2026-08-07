import 'package:auth/auth.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/utils/check_form_submission_report.dart';
import 'package:auth/utils/go_route.dart';
import 'package:auth/views/common/widgets/email_send_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:submission_state/submission_state.dart';

class EmailVerifyButton extends StatelessWidget {
  const EmailVerifyButton({super.key, required this.formKey});

  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgetPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        bool isSuccess =
            checkFormSubmissionReport(formStatus: state.formStatus);

        if (isSuccess) {
          goRoute(routePath: AuthRouterPathConst.forgetPasswordLinkSentRoute);
        }
      },
      builder: (context, state) {
        return EmailSendButton(
          formKey: formKey,
          title: AuthTxtConst.verify,
          isLoading: state is FormSubmitting,
          onPressed: (String? email) {
            context
                .read<ForgetPasswordCubit>()
                .forgotPasswordRequest(email: email);
          },
        );
      },
    );
  }
}
