import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:app_toast/app_toast.dart';

import 'i_data_sources/i_phone_auth_update_service_firebase_auth_data_source.dart';

class PhoneAuthUpdateServiceFirebaseAuthDataSourceImpl
    extends IPhoneAuthUpdateServiceFirebaseAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Future<bool> updatePhone(
      {required PhoneAuthCredential phoneCredential}) async {
    try {
      debugPrint('updatePhone: $phoneCredential');
      //Create an instance of the current user.
      final User? user = _auth.currentUser;

      if (user != null) {
        return await user.updatePhoneNumber(phoneCredential).then((_) {
          AppToast.showToast(msg: 'Phone Number Updated Successfully');
          return true;
        });
      }
      return false;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'credential-already-in-use') {
        AppToast.showToast(msg: 'Mobile Number already Used');
      } else if (e.code == 'invalid-verification-code') {
        AppToast.showToast(msg: 'Invalid Verification Code');
      } else {
        AppToast.showToast(msg: e.message ?? 'Update Failed');
      }

      return false;
    } catch (e) {
      AppToast.showToast(msg: 'Phone number can not update', isErrorMsg: true);
      return false;
    }
  }
}
