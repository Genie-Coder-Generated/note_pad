import 'package:flutter/material.dart';
import 'package:user/views/screens/user_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/view_models/edit_user_cubit/edit_user_cubit.dart';

class CreateUserFloatBtn extends StatelessWidget {
  const CreateUserFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createUserHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const UserEditScreen(),
        onWillPop: () => context.read<EditUserCubit>().clear(),
      ).show(),
    );
  }
}
