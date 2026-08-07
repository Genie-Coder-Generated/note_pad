import 'package:firebase_auth/firebase_auth.dart';

abstract class IPhoneUpdateServiceFirebaseAuthDataSource {
  Future<bool> updatePhone({required PhoneAuthCredential phoneCredential});
}
