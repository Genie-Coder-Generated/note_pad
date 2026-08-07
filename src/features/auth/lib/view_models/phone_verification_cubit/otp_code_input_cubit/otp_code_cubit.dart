import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import 'package:i_validator/i_validator.dart';

part 'otp_code_state.dart';

class OtpCodeCubit extends Cubit<OtpCodeState> with ValidatorMixin {
  OtpCodeCubit() : super(OtpCodeInitial());

  final BehaviorSubject<String> _otpCodeController = BehaviorSubject<String>();

  // stream output
  Stream<String> get otpCode =>
      _otpCodeController.stream.transform(otpValidator);

  // input
  String? onChangedOtpCode(String? smsCode) {
    if (smsCode != null) {
      debugPrint('OtpCodeCubit | onChangedOtpCode |  smsCode:  $smsCode');

      _otpCodeController.sink.add(smsCode);

      validateOtpCode(smsCode);
    }
    return null;
  }

  void validateOtpCode(String otpCode) {
    if (_otpCodeController.hasValue) {
      emit(OtpCodeValid(otpCode: otpCode));
      debugPrint(
          'OtpCodeCubit | validateOtpCode | otpCode: $otpCode state: ${state.toString()}');
    } else {
      final String message =
          _otpCodeController.error as String? ?? kOtpCodeInvalidError;
      emit(OtpCodeInvalid(message: message));
    }
    debugPrint('OtpCodeCubit | validateOtpCode | | state: ${state.toString()} '
        '\nhasValue: ${_otpCodeController.hasValue} Value: ${_otpCodeController.toString()}');
  }

  @override
  Future<void> close() {
    _otpCodeController.close();
    return super.close();
  }
}
