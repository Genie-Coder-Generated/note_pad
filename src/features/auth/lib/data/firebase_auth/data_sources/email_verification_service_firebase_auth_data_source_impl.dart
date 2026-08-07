import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'i_data_sources/i_email_verification_service_firebase_auth_data_source.dart';

class EmailVerificationServiceFirebaseAuthDataSourceImpl
    extends IEmailVerificationServiceFirebaseAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Future<bool> sendEmailVerification(
      {ActionCodeSettings? actionCodeSettings, User? user}) async {
    try {
      user = user ?? _auth.currentUser;

      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification(actionCodeSettings);

        debugPrint(
            'EmailVerificationServiceFirebaseAuthDataSourceImpl | sendEmailVerification | Verification email sent to ${user.email}');

        return true;
      } else {
        debugPrint(
            'EmailVerificationServiceFirebaseAuthDataSourceImpl | sendEmailVerification | No user signed in or email already verified.');
        return false;
      }
    } catch (e) {
      debugPrint(
          'EmailVerificationServiceFirebaseAuthDataSourceImpl | sendEmailVerification | Error sending verification email: $e');
      return false;
    }
  }

  @override
  Future<bool> checkEmailHasVerified({User? user}) async {
    try {
      user = user ?? _auth.currentUser;
      await user?.reload();
      return user?.emailVerified ?? false;
    } catch (e) {
      debugPrint(
          'EmailVerificationServiceFirebaseAuthDataSourceImpl | checkEmailHasVerified | checkEmailHasVerified | $e');
      return false;
    }
  }
}
