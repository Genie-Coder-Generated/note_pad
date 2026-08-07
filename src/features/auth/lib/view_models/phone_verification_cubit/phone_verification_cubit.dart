import 'dart:async';

import 'package:auth/domain/usecases/verify_phone_number.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:loading_state/loading_state.dart';
import 'package:submission_state/view_models/base_bloc/base_state.dart';
import 'package:app_toast/app_toast.dart';

import 'mobile_number_cubit/mobile_number_cubit.dart';
import 'otp_timer_cubit/otp_timer_cubit.dart';

class PhoneVerificationCubit extends Cubit<BaseState> {
  PhoneVerificationCubit({
    required this.verifyPhoneNumber,
    required this.loadingCubit,
    required this.mobileNumberCubit,
    required this.otpTimerCubit,
  }) : super(Initial());

  final VerifyPhoneNumber verifyPhoneNumber;
  final LoadingCubit loadingCubit;
  final OtpTimerCubit otpTimerCubit;
  final MobileNumberCubit mobileNumberCubit;

  Future<void> sendOtpCode() async {
    debugPrint(
        'PhoneVerificationCubit | sendOtpCode | state: ${state.toString()} '
        '\nmobileNumberCubit State: ${mobileNumberCubit.state.toString()} '
        '\notpTimerCubit State: ${otpTimerCubit.state.toString()}');

    if (mobileNumberCubit.state is MobileNumberValid &&
        (otpTimerCubit.state is OtpTimerInitial ||
            otpTimerCubit.state is OtpTimerStop)) {
      debugPrint('PhoneVerificationCubit | sendOtpCode | condition executed');
      emit(SubmittedState());
      loadingCubit.show();

      final String mobileNumber =
          (mobileNumberCubit.state as MobileNumberValid).mobileNumber;

      debugPrint(
          'PhoneVerificationCubit | sendOtpCode | mobileNumber: $mobileNumber');

      final Either<IFailure, bool> eitherResponse =
          await verifyPhoneNumber(mobileNumber);

      debugPrint(
          'PhoneVerificationCubit | sendOtpCode | eitherResponse:${eitherResponse.toString()}');

      eitherResponse.handleReport(
          onFailed: (message) => emit(LoadingFailed(message)),
          onSuccess: (bool isSent) =>
              {otpTimerCubit.startTimer(), emit(Success())},
          successMsg: 'OTP Code Has Been Sent!');

      loadingCubit.hide();
    } else if (mobileNumberCubit is MobileNumberInvalid) {
      // invalid mobile number inputted
      final String message = (mobileNumberCubit as MobileNumberInvalid).message;
      AppToast.showToast(msg: message);
    } else {
      AppToast.showToast(msg: "Something Wrong!");
    }
  }
}

// void resendOtp() {
//   // Implement resend logic here
//   // For example, make API call to resend Otp
//   // Once sent, start the timer again
//   otpTimerCubit.startTimer();
// }
