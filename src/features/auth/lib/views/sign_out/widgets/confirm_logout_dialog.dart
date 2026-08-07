import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/logout_cubit/logout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_dialog/custom_alert_dialog.dart';


void showConfirmLogoutDialog(BuildContext context) {
  CustomDialog.show(
      context: context,
      title: AuthTxtConst.confirmLogout,
      child: Text(AuthTxtConst.areYouSureToLogOut,
          style: AppTextStyles.subtitle),
      okBtnTxt: AuthTxtConst.yes,
      cancelBtnTxt: AuthTxtConst.no,
      okBtnTxtColor: Colors.redAccent,
      onOk: () {
        navigator.goBack();
        context.read<LogoutCubit>().logout();
      });
}
