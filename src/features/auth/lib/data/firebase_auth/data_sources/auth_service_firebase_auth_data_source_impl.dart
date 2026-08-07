import 'package:app_toast/app_toast.dart';
import 'package:auth/auth.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthServiceFirebaseAuthDataSourceImpl
    extends IAuthServiceFirebaseAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Future<bool> signOut() async {
    try {
      if (_auth.currentUser == null) {
        AppToast.showToast(msg: AuthTxtConst.alreadySigOut);
        return false;
      } else {
        await _auth.signOut();
        _auth.currentUser?.reload();
        AppToast.showToast(msg: AuthTxtConst.logOutSuccessfully);
        return true;
      }
    } catch (e) {
      debugPrint('AuthServiceFireStoreDataSourceImpl | logOutUser | error: $e');
      AppToast.showToast(msg: AuthTxtConst.logoutFailed);
      return false;
    }
  }

  @override
  Future<CurrentUserEntity?> signInWithEmailAndPassword(
      {required String email, required String password}) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
          email: email, password: password);

      User? user = userCredential.user;

      return user == null ? null : CurrentUserModel.fromFirebaseUser(user);
    } on FirebaseAuthException catch (e) {
      // Handle authentication errors here
      debugPrint(
          'AuthServiceFireStoreDataSourceImpl | signInUser | Error signing in: ${e.message}');
      return null;
    }
  }

  @override
  Future<CurrentUserEntity?> signUpWithEmailAndPassword(
      {required String email, required String password}) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      User? user = userCredential.user;

      return user == null ? null : CurrentUserModel.fromFirebaseUser(user);
    } on FirebaseAuthException catch (e) {
      // Handle registration errors here
      debugPrint(
          'AuthServiceFireStoreDataSourceImpl | signUpUser | Error signing up: ${e.message}');
      return null;
    }
  }
}
