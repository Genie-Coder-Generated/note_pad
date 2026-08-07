import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/view_models/logout_cubit/logout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_float_button/app_float_button.dart';

class LogOutFloatButton extends StatelessWidget {
  const LogOutFloatButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'logout',
      icon: Icons.exit_to_app,
      label: AuthTxtConst.logout,
      onPressed: () => context.read<LogoutCubit>().logout(),
    );
  }
}
