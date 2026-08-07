import 'package:firebase_auth/firebase_auth.dart';

abstract class IAuthStateServiceFirebaseAuthDataSource {
  User? getCurrentAuthUser();

  Stream<User?> authStateChanges();

  Future<void> reloadCurrentAuthUser();
}
