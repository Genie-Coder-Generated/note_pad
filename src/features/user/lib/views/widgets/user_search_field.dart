import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/view_models/user_search_cubit/user_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class UserSearchField extends StatelessWidget {
  const UserSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<UserSearchCubit>().filterUsers(txt),
        onTapSuffixIcon: () => context.read<UserSearchCubit>().filterUsers(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
