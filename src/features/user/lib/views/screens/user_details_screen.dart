import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:user/views/widgets/create_user_float_btn.dart';

import 'package:user/views/widgets/user_details_app_bar.dart';

import 'package:user/views/widgets/build_user_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/view_models/user_selection_cubit/user_selection_cubit.dart';

class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<UserSelectionCubit>().unSelectUser(),
      child: Scaffold(
        appBar: const UserDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildUserDetails(),
        ),
        floatingActionButton: const CreateUserFloatBtn(),
      ),
    );
  }
}
