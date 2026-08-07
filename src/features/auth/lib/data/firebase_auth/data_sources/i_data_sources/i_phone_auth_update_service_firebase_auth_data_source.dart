import 'package:firebase_auth/firebase_auth.dart';

abstract class IPhoneAuthUpdateServiceFirebaseAuthDataSource {
  Future<bool> updatePhone({required PhoneAuthCredential phoneCredential});
}
