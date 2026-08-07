import 'package:auth/auth.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:router/constants/router_path_const.dart';
import 'package:app_toast/app_toast.dart';

class OtpStateListenerFirebaseAuthDataSourceImpl
    extends IOtpStateListenerFirebaseAuthDataSource {
  final IPhoneUpdateServiceFirebaseAuthDataSource
      iPhoneUpdateServiceFirebaseAuthDataSource;

  OtpStateListenerFirebaseAuthDataSourceImpl(
      {required this.iPhoneUpdateServiceFirebaseAuthDataSource});

  @override
  void onCodeAutoRetrievalTimeout(String verificationId) {
    // TODO: implement onCodeAutoRetrievalTimeout
  }

  @override
  void onCodeSent(
      {required String verificationId, int? resendToken, String? phoneNumber}) {
    try {
      AppToast.showToast(msg: AuthTxtConst.otpCodeHasBeenSent);
      debugPrint(
          'OtpStateListenerFirebaseAuthDataSourceImpl | onCodeSent |  verificationId: $verificationId resendToken: $resendToken');
    navigator.pushNamed(AuthRouterPathConst.otpInputPageRoute,
          args: phoneNumber);
    } catch (e) {
      debugPrint(
          'OtpStateListenerFirebaseAuthDataSourceImpl | onCodeSent | error: $e');
    }
  }

  @override
  void onVerificationCompleted(PhoneAuthCredential phoneCredential) async {
    try {
      AppToast.showToast(msg: AuthTxtConst.phoneNumberVerifiedSuccessfully);

      bool isPhoneUpdated = await iPhoneUpdateServiceFirebaseAuthDataSource
          .updatePhone(phoneCredential: phoneCredential);

      if (isPhoneUpdated) {
        navigator.pushNamedAndRemoveUntil(RouterPathConst.rootLandRoute);
      }
    } catch (e) {
      debugPrint(
          'OtpStateListenerFirebaseAuthDataSourceImpl | onVerificationCompleted | error: $e');
    }
  }

  @override
  void onVerificationFailed(FirebaseAuthException exception) {
    try {
      AppToast.showToast(msg: exception.message ?? exception.code);
      debugPrint(
          'OtpStateListenerFirebaseAuthDataSourceImpl | onVerificationFailed | exception: ${exception.toString()}');
    } catch (e) {
      debugPrint(
          'OtpStateListenerFirebaseAuthDataSourceImpl | onVerificationFailed | error: $e');
    }
  }
}
