import 'package:auth/domain/usecases/verify_phone_number.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:loading_state/loading_state.dart';
import 'package:rxdart/rxdart.dart';

import 'package:i_validator/i_validator.dart';

part 'mobile_number_state.dart';

class MobileNumberCubit extends Cubit<MobileNumberState> with ValidatorMixin {
  MobileNumberCubit(
      {required this.verifyPhoneNumber, required this.loadingCubit})
      : super(MobileNumberInitial());

  final LoadingCubit loadingCubit;
  final VerifyPhoneNumber verifyPhoneNumber;

  final BehaviorSubject<String> _mobileController = BehaviorSubject<String>();

  // stream output
  Stream<String> get mobile =>
      _mobileController.stream.transform(mobileValidator);

  // input
  String? onChangedMobile(String? mobileNumber) {
    if (mobileNumber != null) {
      debugPrint('onChangedMobile Mobile: $mobileNumber');
      _mobileController.sink.add(mobileNumber);

      validateMobileNumber(mobileNumber);
    }

    return null;
  }

  void validateMobileNumber(String mobileNumber) {
    if (_mobileController.hasValue) {
      emit(MobileNumberValid(mobileNumber: mobileNumber));
    } else {
      final String message =
          _mobileController.error as String? ?? kPhoneInvalidError;
      emit(MobileNumberInvalid(message: message));
    }
    debugPrint(
        'MobileNumberCubit | validateMobileNumber | state: ${state.toString()} '
        '\nhasValue: ${_mobileController.hasValue} Value: ${_mobileController.toString()}');
  }

  @override
  Future<void> close() {
    _mobileController.close();
    return super.close();
  }
}
