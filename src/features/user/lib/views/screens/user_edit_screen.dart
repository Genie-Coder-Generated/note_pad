import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/view_models/edit_user_cubit/edit_user_cubit.dart';
import 'package:user/view_models/user_selection_cubit/user_selection_cubit.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/views/widgets/user_edit_form.dart';

class UserEditScreen extends StatelessWidget {
  const UserEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserSelectionCubit, UserSelectionState>(
      builder: (context, state) {
        final UserEntity? user = _getSelectedUser(state);

        return WidgetInitializer<UserEntity?>(
          args: user,
          onInit: (entity) => context.read<EditUserCubit>().initialize(entity),
          // User Edit Form to Add or Update User Info
          child: UserEditForm(user: user),
        );
      },
    );
  }

  UserEntity? _getSelectedUser(UserSelectionState state) {
    return state is UserSelected ? state.userEntity : null;
  }
}
