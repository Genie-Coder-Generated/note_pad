import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/phone_verification_cubit/mobile_number_cubit/mobile_number_cubit.dart';
import 'package:auth/view_models/phone_verification_cubit/phone_verification_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_state/loading_state.dart';
import 'package:reusable_button/reusable_button.dart';


class PhoneVerifyBtn extends StatelessWidget {
  const PhoneVerifyBtn({super.key});

  @override
  Widget build(BuildContext context) {
    final mobileNumberCubit = BlocProvider.of<MobileNumberCubit>(context);
    return BlocBuilder<LoadingCubit, bool>(builder: (context, isLoading) {
      return StreamBuilder<String?>(
          stream: mobileNumberCubit.mobile,
          builder: (BuildContext context, AsyncSnapshot<String?> snap) {
            return AppButton(
              title: AuthTxtConst.getOtpCode,
              disableTouchWhenLoading: true,
              loading: isLoading,
              onPressed: snap.hasError || !snap.hasData
                  ? null
                  : () => context.read<PhoneVerificationCubit>().sendOtpCode(),
            );
          });
    });
  }
}
