import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'i_data_sources/i_otp_state_listener_firebase_auth_data_source.dart';
import 'i_data_sources/i_phone_update_service_firebase_data_source.dart';
import 'i_data_sources/i_phone_verification_service_firebase_auth_data_source.dart';

class PhoneVerificationServiceFirebaseAuthDataSourceImpl
    extends IPhoneVerificationServiceFirebaseAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  late String _verificationId;

  final IPhoneUpdateServiceFirebaseAuthDataSource
      iPhoneUpdateServiceFirebaseAuthDataSource;

  final IOtpStateListenerFirebaseAuthDataSource iOtpStateListener;

  PhoneVerificationServiceFirebaseAuthDataSourceImpl(
      {required this.iPhoneUpdateServiceFirebaseAuthDataSource,
      required this.iOtpStateListener});

  @override
  Future<bool> verifyOtpCode(
      {required String otpCode, String? verificationId}) async {
    try {
      PhoneAuthCredential phoneCredential = PhoneAuthProvider.credential(
          verificationId: verificationId ?? _verificationId, smsCode: otpCode);

      debugPrint(
          'PhoneVerificationServiceFirebaseAuthDataSourceImpl | verifyOtpCode | verificationId: $verificationId _verificationId: $_verificationId phoneCredential: $phoneCredential');

      final bool isUpdate = await iPhoneUpdateServiceFirebaseAuthDataSource
          .updatePhone(phoneCredential: phoneCredential);

      debugPrint(
          'PhoneVerificationServiceFirebaseAuthDataSourceImpl | verifyOtpCode | isUpdate: $isUpdate');
      return isUpdate;
    } catch (e) {
      debugPrint(
          'PhoneVerificationServiceFirebaseAuthDataSourceImpl | verifyOtpCode | Error verifying OTP code: $e');
      return false;
    }
  }

  @override
  Future<void> verifyPhoneNumber({required String phoneNumber}) async {
    try {
      await _auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential phoneAuthCredential) =>
            iOtpStateListener.onVerificationCompleted(phoneAuthCredential),
        verificationFailed: iOtpStateListener.onVerificationFailed,
        codeSent: (String verificationId, int? resendToken) {
          _verificationId = verificationId;
          debugPrint(
              'PhoneVerificationServiceFirebaseAuthDataSourceImpl | verifyPhoneNumber | codeSent | verificationId: $verificationId _verificationId: $_verificationId');
          return iOtpStateListener.onCodeSent(
              verificationId: verificationId,
              resendToken: resendToken,
              phoneNumber: phoneNumber);
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _verificationId = verificationId;
          iOtpStateListener.onCodeAutoRetrievalTimeout(verificationId);
        },
      );
    } catch (e) {
      debugPrint(
          'PhoneVerificationServiceFirebaseAuthDataSourceImpl | sendOtpCode | Error sending OTP code: $e');
    }
  }
}
