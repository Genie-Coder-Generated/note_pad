import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/data/data_sources/i_data_sources/i_forgot_password_service.dart';
import 'package:auth/data/models/forgot_password_request_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:app_toast/app_toast.dart';

class ForgotPasswordServiceFirebaseAuthDataSourceImpl
    extends IForgotPasswordService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Future<bool> sendForgotPasswordRequest(
      ForgotPasswordRequestModel forgotPasswordRequestModel) async {
    try {
      final String? email = forgotPasswordRequestModel.email;

      if (email == null) {
        AppToast.showToast(msg: AuthTxtConst.plzEnterYourValidEmail);
        return false;
      }

      return await _auth
          .sendPasswordResetEmail(email: email)
          .then((value) => true)
          .whenComplete(
            () => AppToast.showToast(
              msg: AuthTxtConst.plzCheckEmailWeSentLinkForResetPassword,
            ),
          )
          .catchError((onError) {
        debugPrint(
            'ForgetPasswordServiceFirebaseAuthDataSourceImpl | sendForgotPasswordRequest | catchError: ${onError.toString()}');
        AppToast.showToast(
            msg: AuthTxtConst.resetPasswordFailed, isErrorMsg: true);
        debugPrint(
            'FirebaseAuthServiceImpl | sendResetPasswordEmail | Reset Password catchError Error: $onError');
        return false;
      });
    } catch (e) {
      debugPrint(
          'ForgetPasswordServiceFirebaseAuthDataSourceImpl | sendForgotPasswordRequest | error: ${e.toString()}');

      AppToast.showToast(
          msg: AuthTxtConst.resetPasswordFailed, isErrorMsg: true);
      return false;
    }
  }
}
