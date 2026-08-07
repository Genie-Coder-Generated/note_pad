import 'package:firebase_auth/firebase_auth.dart';

abstract class IEmailVerificationServiceFirebaseAuthDataSource {
  Future<bool> sendEmailVerification(
      {ActionCodeSettings? actionCodeSettings, User? user});
  Future<bool> checkEmailHasVerified({User? user});
}
