import 'package:firebase_auth/firebase_auth.dart';

abstract class IOtpStateListenerFirebaseAuthDataSource {
  void onVerificationCompleted(PhoneAuthCredential phoneCredential);

  void onVerificationFailed(FirebaseAuthException exception);

  void onCodeSent(
      {required String verificationId, int? resendToken, String? phoneNumber});

  void onCodeAutoRetrievalTimeout(String verificationId);
}
