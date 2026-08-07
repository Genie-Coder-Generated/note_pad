import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/assets/mock_data/fake_user_data.dart';
import 'package:user/view_models/save_user_list_cubit/save_user_list_cubit.dart';
import 'package:reusable_button/reusable_button.dart';

class UserListSaveRequestForm extends StatelessWidget {
  const UserListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveUserListCubit>().saveUsers(users: fakeUsers),
      ),
    );
  }
}
