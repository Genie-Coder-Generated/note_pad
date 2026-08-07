import 'package:auth/auth.dart';

abstract class IAuthServiceFirebaseAuthDataSource {
  Future<CurrentUserEntity?> signInWithEmailAndPassword(
      {required String email, required String password});

  Future<CurrentUserEntity?> signUpWithEmailAndPassword(
      {required String email, required String password});

  Future<bool> signOut();
}
