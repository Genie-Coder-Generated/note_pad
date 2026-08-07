import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/utils/check_form_submission_report.dart';
import 'package:auth/utils/go_route.dart';
import 'package:auth/view_models/reset_password_bloc/password_changer_bloc.dart';
import 'package:auth/views/common/widgets/error_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:submission_state/submission_state.dart';
import 'package:provider/provider.dart';
import 'package:router/constants/router_path_const.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:app_toast/app_toast.dart';

class ResetPasswordButton extends StatelessWidget {
  const ResetPasswordButton({super.key, required this.formKey});

  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    PasswordChangerBloc forgotPasswordCubit =
        Provider.of<PasswordChangerBloc>(context, listen: false);

    return BlocConsumer<PasswordChangerBloc, ResetPasswordState>(
      listener: (context, state) {
        bool isSuccess =
            checkFormSubmissionReport(formStatus: state.formStatus);

        if (isSuccess) {
          goRoute(routePath: RouterPathConst.homePageRoute);
        }
      },
      builder: (context, state) {
        return StreamBuilder<bool?>(
            stream: forgotPasswordCubit.validatePasswordFormWithOldPassword,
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
                                    .read<PasswordChangerBloc>()
                                    .add(ResetPasswordSubmitted());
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
