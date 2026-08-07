import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/view_models/user_list_cubit/user_list_cubit.dart';
import 'package:user/views/widgets/user_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class UserDetailsListLoader extends StatelessWidget {
  const UserDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserListCubit, UserListState>(
        bloc: context.read<UserListCubit>()..loadAllUsers(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is UserListLoaded) {
            final List<UserEntity> users = state.userList;
            debugPrint('UserList | users length: ${users.length}');

            return UserDetailsListBuilder(users: users);
          } else if (state is UserListLoading) {
            return const BuildLoading();
          } else if (state is UserListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No User Available.');
          }
        });
  }
}
