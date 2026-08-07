import 'package:auth/constants/auth_txt_const.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:app_toast/app_toast.dart';

import 'i_data_sources/i_password_service.dart';

class PasswordServiceFirebaseAuthDataSourceImpl extends IPasswordService {
  final FirebaseAuth _firebaseAuth;

  PasswordServiceFirebaseAuthDataSourceImpl({FirebaseAuth? auth})
      : _firebaseAuth = auth ?? FirebaseAuth.instance;

  @override
  Future<bool> changePassword(String password) async {
    try {
      debugPrint('Changing new password: $password');
      final User? user = _firebaseAuth.currentUser;

      if (user != null) {
        //Create an instance of the current user.

        //Pass in the password to updatePassword.
        return await user.updatePassword(password).then((_) {
          AppToast.showToast(msg: AuthTxtConst.passwordChangedSuccessfully);
          return true;
        });
      }
      return false;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        AppToast.showToast(
            msg: AuthTxtConst.logInAgainToChangePassword, isErrorMsg: true);
      } else {
        // debugPrint('${e.message} to Change Password');
        AppToast.showToast(
            msg: "${e.message} ${AuthTxtConst.toChangePassword}",
            isErrorMsg: true);
      }
      return false;
    } catch (e) {
      AppToast.showToast(
          msg: AuthTxtConst.failedToChangePassword, isErrorMsg: true);
      // debugPrint("Password can't be changed for Error:" + e.toString());
      return false;
    }
  }

  @override
  Future<bool> changePasswordWithOldPassword(
      {required String oldPassword,
      required String newPassword,
      String? email}) async {
    try {
      final User? user = _firebaseAuth.currentUser;

      email = email ?? user?.email;

      if (user != null && email != null) {
        final AuthCredential cred =
            EmailAuthProvider.credential(email: email, password: oldPassword);

        final UserCredential userCredential =
            await user.reauthenticateWithCredential(cred);

        return await userCredential.user?.updatePassword(newPassword).then((_) {
              //Success, do something
              AppToast.showToast(msg: AuthTxtConst.passwordChangedSuccessfully);
              debugPrint(
                  'Password changed Successfully UserCredential: ${userCredential.toString()}');
              return true;
            }) ??
            false;
      }
      return false;
    } on FirebaseAuthException catch (e) {
      debugPrint(
          'FirebasePasswordFirebaseAuthServiceImpl | changePasswordWithOldPassword | error code: ${e.code} Message: ${e.message}');
      AppToast.showToast(msg: e.message.toString(), isErrorMsg: true);
      return false;
    } catch (e) {
      debugPrint(
          'FirebasePasswordFirebaseAuthServiceImpl | changePasswordWithOldPassword | error: $e');
      return false;
    }
  }
}
