import 'package:auth/constants/auth_txt_const.dart';
import 'package:flutter/material.dart';
import 'package:reusable_dialog/reusable_dialog.dart';
import 'package:app_ritch_txt/app_ritch_txts.dart';

class AuthAlertDialog {
  static void requestToEmailVerify(
      {required BuildContext context, String? email, VoidCallback? onVerify}) {
    return CustomDialog.show(
      context: context,
      title: AuthTxtConst.verifyEmail,
      cancelBtnTxt: null,
      onOk: onVerify ?? () {},
      child: AppRichTxt(
        fstTxt: '${AuthTxtConst.plzClickOnTheVerificationUrlInYourEmail}:\n',
        boldTxt: email,
      ),
    );
  }
}
