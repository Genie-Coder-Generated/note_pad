import 'package:auth/auth.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/utils/check_form_submission_report.dart';
import 'package:auth/utils/go_route.dart';
import 'package:auth/views/common/widgets/error_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:submission_state/submission_state.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:app_toast/app_toast.dart';

class SignUpButton extends StatelessWidget {
  const SignUpButton({super.key, required this.formKey});

  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpBloc, SignUpState>(
      listener: (context, state) async {
        // clear input fields data
        context.read<SignUpBloc>().clearSignUpFields();

        bool isSuccess = checkFormSubmissionReport(
            formStatus: state.formStatus,
            successTxt: AuthTxtConst.accountCreatedSuccessfully);

        if (isSuccess) {
          goRoute(routePath: AuthRouterPathConst.signInPageRoute);
        }
      },
      builder: (context, state) {
        return StreamBuilder<bool?>(
            stream: context.read<SignUpBloc>().submitCheck,
            builder: (BuildContext context, AsyncSnapshot<bool?> snap) {
              return Column(
                children: [
                  AppButton(
                      title: AuthTxtConst.signUp,
                      disableTouchWhenLoading: true,
                      loading: state.formStatus is FormSubmitting,
                      onPressed: snap.hasError
                          ? null
                          : () {
                              final FormState? formState = formKey.currentState;
                              if (snap.hasData &&
                                  formState != null &&
                                  formState.validate()) {
                                context
                                    .read<SignUpBloc>()
                                    .add(SignUpSubmitted());
                              } else {
                                // show error message
                                AppToast.showToast(
                                    msg: AuthTxtConst.opsSomeThingWrong);
                              }
                            }),
                  // display error text
                  if (snap.hasError) const ErrorView(),
                ],
              );
            });
      },
    );
  }
}
