import 'package:app_toast/app_toast.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/utils/go_route.dart';
import 'package:auth/view_models/email_verification_cubit/email_verification_checker/email_verification_checker_cubit.dart';
import 'package:auth/views/email_verification/widgets/auth_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:router/constants/router_path_const.dart';
import 'package:reusable_button/reusable_button.dart';

class CheckEmailVerificationButton extends StatelessWidget {
  const CheckEmailVerificationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EmailVerificationCheckerCubit,
        EmailVerificationCheckerState>(
      listener: (context, state) {
        if (state is EmailVerified) {
          final bool isVerified =
              state.emailVerificationCheckerEntity.isVerified;
          final String? email = state.emailVerificationCheckerEntity.email;
          if (!isVerified) {
            debugPrint('Email not Verified alert dialog was called');

            if (email != null) {
              AuthAlertDialog.requestToEmailVerify(
                  email: email, context: context);
            }
          } else {
            AppToast.showToast(msg: AuthTxtConst.emailVerifiedSuccessfully);
            // context.read<AuthCubit>().checkAuthStatus();
            goRoute(routePath: RouterPathConst.rootLandRoute);
          }
        }
      },
      builder: (context, state) {
        return AppButton(
          disableTouchWhenLoading: true,
          loading: state is EmailVerificationChecking,
          onPressed: () async => context
              .read<EmailVerificationCheckerCubit>()
              .checkEmailVerification(context: context),
          title: AuthTxtConst.checkVerification,
        );
      },
    );
  }
}
