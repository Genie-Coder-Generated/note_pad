import 'package:auth/domain/usecases/verify_otp_code.dart';
import 'package:auth/view_models/phone_verification_cubit/otp_code_input_cubit/otp_code_cubit.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:loading_state/loading_state.dart';
import 'package:app_toast/app_toast.dart';

part 'otp_verification_state.dart';

class OtpVerificationCubit extends Cubit<OtpVerificationState> {
  OtpVerificationCubit({
    required this.verifyOtpCode,
    required this.loadingCubit,
    required this.otpCodeCubit,
  }) : super(OtpVerificationInitial());

  final VerifyOtpCode verifyOtpCode;
  final LoadingCubit loadingCubit;
  final OtpCodeCubit otpCodeCubit;

  // check otp code verification status
  Future<void> verifyOtp() async {
    debugPrint('OtpVerificationCubit | verifyOtp | ');
    if (otpCodeCubit.state is OtpCodeValid) {
      emit(OtpVerificationProcessing());
      loadingCubit.show();

      final String otpCode = (otpCodeCubit.state as OtpCodeValid).otpCode;

      final Either<IFailure, bool> eitherResponse =
          await verifyOtpCode(otpCode);

      eitherResponse.handleReport(
          onFailed: (message) => emit(OtpVerificationFailed(message: message)),
          onSuccess: (bool isSent) => emit(OtpVerificationSuccess()),
          successMsg: 'Phone Number Verified Successfully!');

      loadingCubit.hide();
    } else {
      // invalid OTP Code inputted
      AppToast.showToast(msg: (otpCodeCubit.state as OtpCodeInvalid).message);
    }
  }
}
