import 'package:app_toast/app_toast.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/phone_verification_cubit/otp_code_input_cubit/otp_code_cubit.dart';
import 'package:auth/view_models/phone_verification_cubit/otp_verification_cubit/otp_verification_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_state/loading_state.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:router/constants/router_path_const.dart';
import 'package:reusable_button/reusable_button.dart';


class OtpCodeVerifyBtn extends StatelessWidget {
  const OtpCodeVerifyBtn({super.key});

  @override
  Widget build(BuildContext context) {
    final otpCodeCubit = BlocProvider.of<OtpCodeCubit>(context);
    return BlocListener<OtpVerificationCubit, OtpVerificationState>(
      listener: (context, state) {
        if (state is OtpVerificationSuccess) {
          debugPrint('OtpCodeSubmitBtn | build | sate: ${state.toString()}');

          AppToast.showToast(msg: AuthTxtConst.otpCodeVerifiedSuccessfully);

          navigator.pushNamedAndRemoveUntil(RouterPathConst.rootLandRoute);
          // context.read<AuthCubit>().checkAuthStatus();
        }
      },
      child: BlocBuilder<LoadingCubit, bool>(builder: (context, isLoading) {
        return StreamBuilder<String?>(
            stream: otpCodeCubit.otpCode,
            builder: (BuildContext context, AsyncSnapshot<String?> snap) {
              return AppButton(
                title: AuthTxtConst.verify,
                disableTouchWhenLoading: true,
                loading: isLoading,
                onPressed: snap.hasError || !snap.hasData
                    ? null
                    : () => context.read<OtpVerificationCubit>().verifyOtp(),
              );
            });
      }),
    );
  }
}
