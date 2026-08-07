import 'package:app_toast/app_toast.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/utils/check_form_submission_report.dart';
import 'package:auth/utils/go_route.dart';
import 'package:auth/view_models/signin_bloc/login_rx_bloc.dart';
import 'package:auth/view_models/signin_bloc/login_state.dart';
import 'package:auth/views/common/widgets/error_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:submission_state/submission_state.dart';
import 'package:router/constants/router_path_const.dart';
import 'package:reusable_button/reusable_button.dart';

class SignInButton extends StatelessWidget {
  const SignInButton({super.key, required this.formKey});

  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginRxBloc, LogInState>(
      listener: (context, state) {
        // clear input fields data
        context.read<LoginRxBloc>().clearSignInFields();
        bool isSuccess =
            checkFormSubmissionReport(formStatus: state.formStatus);

        debugPrint('SignInButton | build | isSuccess: $isSuccess');

        if (isSuccess) {
          // context.read<AuthCubit>().checkAuthStatus();
          // context.read<AuthHydratedCubit>().authenticated();

          goRoute(routePath: RouterPathConst.rootLandRoute);
        }
      },
      builder: (context, state) {
        return StreamBuilder<bool>(
            stream: context.read<LoginRxBloc>().submitCheck,
            builder: (BuildContext context, AsyncSnapshot<bool> snap) {
              return Column(
                children: [
                  AppButton(
                      title: AuthTxtConst.logIn,
                      disableTouchWhenLoading: true,
                      loading: state.formStatus is FormSubmitting,
                      onPressed: snap.hasError
                          ? null
                          : () {
                              debugPrint(
                                  'SignInButton | snap.hasData: ${snap.hasData} form is valid: ${(formKey.currentState?.validate() == true)}');
                              if (snap.hasData &&
                                  (formKey.currentState?.validate() == true)) {
                                // submit login form
                                context
                                    .read<LoginRxBloc>()
                                    .add(LoginSubmitted());
                              } else {
                                debugPrint(
                                    'SignInButton | else snapHasError: ${snap.error.toString()}');
                                // show error message
                                AppToast.showToast(
                                    msg:
                                        'Please! Input your email & password correctly');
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
