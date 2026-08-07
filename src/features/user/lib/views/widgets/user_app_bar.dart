import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_app_bar/reusable_app_bar.dart';
import 'package:user/view_models/user_search_cubit/user_search_cubit.dart';
import 'package:user/views/widgets/user_app_bar_action_list.dart';

// Title, Sub-Title, Profile App Bar
class UserAppBar extends StatelessWidget implements PreferredSizeWidget {
  const UserAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SearchableAppBar(
      leadingWidth: 8.0,
      searchController: TextEditingController(text: ''),
      onChanged: (String txt) =>
          context.read<UserSearchCubit>().filterUsers(txt),
      onTapClearIcon: () => context.read<UserSearchCubit>().filterUsers(''),
      actionsList: userAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
