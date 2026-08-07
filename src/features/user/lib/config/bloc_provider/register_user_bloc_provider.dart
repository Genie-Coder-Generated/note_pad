import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/user.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:user/view_models/save_user_list_cubit/save_user_list_cubit.dart';
import 'package:user/view_models/user_delete_cubit/user_delete_cubit.dart';



import 'package:user/view_models/user_search_cubit/user_search_cubit.dart';


abstract final class UserBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- User Bloc Provider ------
    BlocProvider<UserSelectionCubit>.value(
      value: sl<UserSelectionCubit>(),
    ),
    BlocProvider<EditUserCubit>(
      create: (BuildContext context) => sl<EditUserCubit>(),
    ),
    BlocProvider<UserListCubit>(
      create: (BuildContext context) => sl<UserListCubit>(),
    ),
    BlocProvider<SaveUserListCubit>(
      create: (BuildContext context) => sl<SaveUserListCubit>(),
    ),
    
    BlocProvider<UserDeleteCubit>(
      create: (BuildContext context) => sl<UserDeleteCubit>(),
    ),
    
    
    BlocProvider<UserSearchCubit>(
      create: (BuildContext context) => sl<UserSearchCubit>(),
    ),
    
  ];
}